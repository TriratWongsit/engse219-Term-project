<?php
include 'db.php';

if(!isset($_GET['id']) || !is_numeric($_GET['id'])){
    die("Invalid player ID");
}
$player_id = (int)$_GET['id'];

$player = $conn->query("SELECT * FROM Players WHERE player_id=$player_id")->fetch_assoc();
if(!$player) die("Player not found"); 

// --- Add Character ---
if(isset($_POST['add_character'])){
    $name = $_POST['name'];
    $race_id = $_POST['race_id'];
    $level = 1;

    $stmt = $conn->prepare("INSERT INTO Characters(player_id,name,race_id,level,hp,magicka,stamina,carry_weight,defense,perk_points) VALUES (?,?,?,?,100,100,100,100,0,0)");
    $stmt->bind_param("isii",$player_id,$name,$race_id,$level);
    $stmt->execute();
    $char_id = $conn->insert_id;
    $stmt->close();

    // Initialize Skills
    $skills = $conn->query("SELECT skill_id FROM Skills");
    while($s=$skills->fetch_assoc()){
        $conn->query("INSERT INTO CharacterSkills(char_id,skill_id,skill_level) VALUES ($char_id,".$s['skill_id'].",0)");
    }

    // Initialize Perks
    $perks = $conn->query("SELECT perk_id FROM Perks");
    while($p=$perks->fetch_assoc()){
        $conn->query("INSERT INTO CharacterPerks(char_id,perk_id,unlocked) VALUES ($char_id,".$p['perk_id'].",0)");
    }

    echo "<script>alert('เพิ่ม Character เรียบร้อยแล้ว!');</script>";
}

// --- Delete Character ---
if(isset($_POST['delete_character'])){
    $char_id_del = (int)$_POST['char_id'];
    
    $conn->query("DELETE FROM CharacterEquip WHERE char_id=$char_id_del");
    $conn->query("DELETE FROM CharacterSkills WHERE char_id=$char_id_del");
    $conn->query("DELETE FROM CharacterPerks WHERE char_id=$char_id_del");
    $conn->query("DELETE FROM Characters WHERE char_id=$char_id_del");

    echo "<script>alert('Character ถูกลบเรียบร้อย');</script>";
}

// ดึงข้อมูล Character ของ Player
$chars = $conn->query("SELECT * FROM Characters WHERE player_id=$player_id"); //รับค่า id ของผู้เล่นผ่าน URL แล้วดึงตัวละครที่มี player_id ตรงกันออกมาแสดง

// ดึงข้อมูล Race
$races = $conn->query("SELECT * FROM Races");
?>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Player Detail - Oblivion Remastered RPG</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<!-- Header Oblivion Remastered -->
<div class="header">Oblivion Remastered</div>

<!-- กล่องหลัก -->
<div class="big-box">
    <a href="index.php">⬅ Back</a>
<h2>Player: <?= htmlspecialchars($player['username']) ?> (<?= htmlspecialchars($player['email']) ?>)</h2>

<h3>Add Character</h3>
<form method="post" action="" class="equip-form" style="flex-wrap: wrap; gap: 10px;">
    <input type="text" name="name" placeholder="Character Name" required style="flex:1; padding:5px; border-radius:5px; border:1px solid #ccc;">
    <select name="race_id" style="flex:1; padding:5px; border-radius:5px; border:1px solid #ccc;">
        <?php while($r=$races->fetch_assoc()){ ?>
            <option value="<?= $r['race_id'] ?>"><?= htmlspecialchars($r['name']) ?></option>
        <?php } ?>
    </select>
    <button type="submit" name="add_character" class="btn-equip">Add Character</button>
</form> <!--เพิ่มตัวละครใหม่ โดยให้ผู้ใช้กรอกชื่อและเลือกเผ่าของตัวละคร-->

<h3>Characters</h3>
<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Level</th>
    <th>Perk Points</th>
    <th>Actions</th>
</tr>
<?php while($c=$chars->fetch_assoc()){ ?>
<tr>
    <td><?= $c['char_id'] ?></td>
    <td><?= htmlspecialchars($c['name']) ?></td>
    <td><?= $c['level'] ?></td>
    <td><?= $c['perk_points'] ?></td>
    <td>
        <a href="character_detail.php?id=<?= $c['char_id'] ?>" class="btn-equip">View</a>
        <form method="post" class="inline-form" onsubmit="return confirm('Are you sure you want to delete this character?');">
            <input type="hidden" name="char_id" value="<?= $c['char_id'] ?>">
            <button type="submit" name="delete_character" class="btn-remove">Delete</button>
        </form>
    </td>
</tr>
<?php } ?>
</table>
</div> <!-- ปิด big-box -->

</body>
</html>
