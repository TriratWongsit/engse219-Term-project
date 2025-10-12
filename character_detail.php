<?php
include 'db.php';

if(!isset($_GET['id']) || !is_numeric($_GET['id'])){
    die("Invalid character ID");
}
$char_id = (int)$_GET['id'];

// ดึงข้อมูลตัวละคร
$char = $conn->query("SELECT * FROM Characters WHERE char_id=$char_id")->fetch_assoc();
if(!$char) die("Character not found");

// ✅ --- LEVEL UP ---
if(isset($_POST['levelup'])){
    // เพิ่มเลเวลสูงสุดไม่เกิน 20
    if($char['level'] < 20){
        $conn->query("UPDATE Characters SET level=level+1, status_points=status_points+10, perk_points=perk_points+1 WHERE char_id=$char_id");
    }
    header("Location: character_detail.php?id=$char_id#status");
    exit;
}

// ✅ --- UPGRADE STATUS ---
if(isset($_POST['upgrade_stat'])){
    $stat = $_POST['stat'];
    if(!in_array($stat, ['hp','magicka','stamina'])) die("Invalid stat");

    // ตรวจสอบแต้ม
    $char = $conn->query("SELECT status_points, hp, magicka, stamina, carry_weight FROM Characters WHERE char_id=$char_id")->fetch_assoc();
    if($char['status_points'] > 0){
        // เพิ่มค่า stat
        $conn->query("UPDATE Characters SET $stat = $stat + 1, status_points = status_points - 1 WHERE char_id=$char_id");

        // ✅ ถ้า stamina ครบทุก 10 → carry_weight +5
        if($stat === 'stamina'){
            $newSta = $char['stamina'] + 1;
            if($newSta % 10 == 0){
                $conn->query("UPDATE Characters SET carry_weight = carry_weight + 5 WHERE char_id=$char_id");
            }
        }
    }
    header("Location: character_detail.php?id=$char_id#status");
    exit;
}

// ✅ --- UPGRADE SKILL ---
if(isset($_POST['upgrade_skill'])){
    $skill_id = (int)$_POST['skill_id'];
    $conn->query("UPDATE CharacterSkills SET skill_level=LEAST(skill_level+1,50) WHERE char_id=$char_id AND skill_id=$skill_id");
    header("Location: character_detail.php?id=$char_id#skills");
    exit;
}

// ✅ --- UNLOCK PERK ---
if(isset($_POST['unlock_perk'])){
    $perk_id = (int)$_POST['perk_id'];
    $perk = $conn->query("SELECT skill_id, required_level FROM Perks WHERE perk_id=$perk_id")->fetch_assoc();
    $skill_level = $conn->query("SELECT skill_level FROM CharacterSkills WHERE char_id=$char_id AND skill_id=".$perk['skill_id'])->fetch_assoc()['skill_level'];
    $perk_points = $conn->query("SELECT perk_points FROM Characters WHERE char_id=$char_id")->fetch_assoc()['perk_points'];
    
    if($skill_level >= $perk['required_level'] && $perk_points > 0){
        $conn->query("UPDATE CharacterPerks SET unlocked=1 WHERE char_id=$char_id AND perk_id=$perk_id");
        $conn->query("UPDATE Characters SET perk_points=perk_points-1 WHERE char_id=$char_id");
    }
    header("Location: character_detail.php?id=$char_id#perks");
    exit;
}

// ✅ --- EQUIP ITEM ---
if(isset($_POST['equip_item'])){
    $item_id = (int)$_POST['item_id'];
    $item = $conn->query("SELECT slot_type_id FROM Items WHERE item_id=$item_id")->fetch_assoc();
    if(!$item) die("Invalid item");

    $slot_type_id = $item['slot_type_id'];
    $slot = $conn->query("SELECT max_items FROM SlotTypes WHERE slot_type_id=$slot_type_id")->fetch_assoc();

    if($slot['max_items'] == 1){
        $conn->query("DELETE FROM CharacterEquip WHERE char_id=$char_id AND slot_type_id=$slot_type_id");
    }

    $conn->query("INSERT INTO CharacterEquip(char_id, item_id, slot_type_id) VALUES ($char_id, $item_id, $slot_type_id)");
    header("Location: character_detail.php?id=$char_id#equipment");
    exit;
}

// ✅ --- REMOVE ITEM ---
if(isset($_POST['remove_item'])){
    $char_equip_id = (int)$_POST['char_equip_id'];
    $conn->query("DELETE FROM CharacterEquip WHERE char_equip_id=$char_equip_id");
    header("Location: character_detail.php?id=$char_id#equipment");
    exit;
}

// ✅ --- ดึงข้อมูลทั้งหมดเพื่อแสดง ---
$skills = $conn->query("SELECT cs.skill_id, cs.skill_level, s.skill_name 
                        FROM CharacterSkills cs 
                        JOIN Skills s ON cs.skill_id=s.skill_id 
                        WHERE cs.char_id=$char_id");

$perks = $conn->query("SELECT cp.perk_id, cp.unlocked, p.perk_name, p.required_level 
                       FROM CharacterPerks cp 
                       JOIN Perks p ON cp.perk_id=p.perk_id 
                       WHERE cp.char_id=$char_id");

$slots = $conn->query("SELECT * FROM SlotTypes");

$characterItems = $conn->query("
    SELECT ce.char_equip_id, ce.item_id, i.name, i.slot_type_id
    FROM CharacterEquip ce
    JOIN Items i ON ce.item_id = i.item_id
    WHERE ce.char_id = $char_id
");
$itemsBySlot = [];
while($ci = $characterItems->fetch_assoc()){
    $itemsBySlot[$ci['slot_type_id']][] = $ci;
}

$allItems = $conn->query("SELECT * FROM Items");
$itemsBySlotType = [];
while($i = $allItems->fetch_assoc()){
    $itemsBySlotType[$i['slot_type_id']][] = $i;
}
?>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Character Detail</title>
<style>

</style>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<!-- 🪶 Oblivion Remastered Header -->
<div class="header">SKYRIM</div>

<div class="big-box">
<a href="player_detail.php?id=<?= $char['player_id'] ?>">⬅ Back</a>
<h2>Character: <?= $char['name'] ?></h2>

<!-- 🪶 Oblivion Remastered Header -->
<h3 id="Status">Status</h3>
<p> 
  Level: <?= $char['level'] ?> |
  HP: <?= $char['hp'] ?> |
  Magicka: <?= $char['magicka'] ?> |
  Stamina: <?= $char['stamina'] ?> |
  Carry Weight: <?= $char['carry_weight'] ?> |
  Status Points: <?= $char['status_points'] ?> |
  Perk Points: <?= $char['perk_points'] ?>
</p>
<form method="post"><button name="levelup">Level Up</button></form>

<!-- ปุ่มอัพ status -->
<form method="post">
  <input type="hidden" name="stat" value="hp">
  <button name="upgrade_stat" <?= $char['status_points']<=0 ? "disabled" : "" ?>>+ HP</button>
</form>

<form method="post">
  <input type="hidden" name="stat" value="magicka">
  <button name="upgrade_stat" <?= $char['status_points']<=0 ? "disabled" : "" ?>>+ Magicka</button>
</form>

<form method="post">
  <input type="hidden" name="stat" value="stamina">
  <button name="upgrade_stat" <?= $char['status_points']<=0 ? "disabled" : "" ?>>+ Stamina</button>
</form>

<h3 id="Skills">Skills</h3>
<table>
<tr><th>Skill</th><th>Level</th><th>Upgrade</th></tr>
<?php while($s=$skills->fetch_assoc()){ ?>
<tr>
<td><?= $s['skill_name'] ?></td>
<td><?= $s['skill_level'] ?></td>
<td>
<form method="post">
<input type="hidden" name="skill_id" value="<?= $s['skill_id'] ?>">
<button name="upgrade_skill">+1</button>
</form>
</td>
</tr>
<?php } ?>
</table>

<h3 id="Perks">Perks</h3>
<table>
<tr><th>Perk</th><th>Required Skill Level</th><th>Status</th><th>Unlock</th></tr>
<?php while($p=$perks->fetch_assoc()){ ?>
<tr>
<td><?= $p['perk_name'] ?></td>
<td><?= $p['required_level'] ?></td>
<td><?= $p['unlocked'] ? "Unlocked" : "Locked" ?></td>
<td>
<?php if(!$p['unlocked'] && $char['perk_points']>0){ ?>
<form method="post">
<input type="hidden" name="perk_id" value="<?= $p['perk_id'] ?>">
<button name="unlock_perk">Unlock</button>
</form>
<?php } ?>
</td>
</tr>
<?php } ?>
</table>

<h3 id="Equipment">Equipment</h3>
<div class="equipment-grid">
<?php while($slot = $slots->fetch_assoc()){ ?>
  <div class="slot-card">
    <h4><?= htmlspecialchars($slot['name']) ?> <small>(Max <?= $slot['max_items'] ?>)</small></h4>

    <div class="equipped-items">
      <?php if(!empty($itemsBySlot[$slot['slot_type_id']])): ?>
        <?php foreach($itemsBySlot[$slot['slot_type_id']] as $it): ?>
          <div class="item-row">
            <span class="item-name"><?= htmlspecialchars($it['name']) ?></span>
            <form method="post" class="inline-form">
              <input type="hidden" name="char_equip_id" value="<?= $it['char_equip_id'] ?>">
              <button type="submit" name="remove_item" class="btn-remove">Remove</button>
            </form>
          </div>
        <?php endforeach; ?>
      <?php else: ?>
        <p class="no-item">No item equipped</p>
      <?php endif; ?>
    </div>

    <form method="post" class="equip-form">
      <input type="hidden" name="slot_type_id" value="<?= $slot['slot_type_id'] ?>">
      <select name="item_id" class="item-select">
        <?php foreach($itemsBySlotType[$slot['slot_type_id']] ?? [] as $it): ?>
          <option value="<?= $it['item_id'] ?>"><?= htmlspecialchars($it['name']) ?></option>
        <?php endforeach; ?>
      </select>
      <button type="submit" name="equip_item" class="btn-equip">Equip</button>
    </form>
  </div>
<?php } ?>
</div>

<script>
window.addEventListener('beforeunload', function () {
  localStorage.setItem('scrollPosition', window.scrollY);
});
window.addEventListener('load', function () {
  const scrollPosition = localStorage.getItem('scrollPosition');
  if (scrollPosition !== null) {
    window.scrollTo(0, scrollPosition);
    localStorage.removeItem('scrollPosition');
  }
});

</script>


</div>
</body>
</html>
