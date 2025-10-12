<?php
include 'db.php';

// --- Add Player ---
if(isset($_POST['add_player'])){
    $username = $_POST['username'];
    $email = $_POST['email']; //ใช้คำสั่ง SQL INSERT INTO เพื่อเพิ่มข้อมูลในตาราง Players ครับ

    // ตรวจสอบ username/email ซ้ำ
    $check = $conn->prepare("SELECT player_id FROM Players WHERE username=? OR email=?");
    $check->bind_param("ss",$username,$email);
    $check->execute();
    $check->store_result();  

    if($check->num_rows > 0){
        echo "<script>alert('Username หรือ Email มีในระบบแล้ว!');</script>";
    } else {
        $stmt = $conn->prepare("INSERT INTO Players(username,email) VALUES (?,?)");
        $stmt->bind_param("ss",$username,$email);
        $stmt->execute();
        $stmt->close();
        echo "<script>alert('เพิ่ม Player เรียบร้อยแล้ว!');</script>";
    }
    $check->close();
}

// --- Delete Player ---
if(isset($_POST['delete_player'])){
    $player_id_del = (int)$_POST['player_id'];
    
    // ลบ Character ของ Player ก่อน
    $chars = $conn->query("SELECT char_id FROM Characters WHERE player_id=$player_id_del");
    while($c=$chars->fetch_assoc()){
        $cid = $c['char_id'];
        $conn->query("DELETE FROM CharacterSkills WHERE char_id=$cid");
        $conn->query("DELETE FROM CharacterPerks WHERE char_id=$cid");
        $conn->query("DELETE FROM CharacterEquip WHERE char_id=$cid");
        $conn->query("DELETE FROM Characters WHERE char_id=$cid");
    }
    
    // ลบ Player
    $conn->query("DELETE FROM Players WHERE player_id=$player_id_del");
    echo "<script>alert('Player และ Character ทั้งหมดถูกลบแล้ว');</script>";
}

// ดึงข้อมูล Player
$players = $conn->query("SELECT * FROM Players");  //ดึงข้อมูลผู้เล่นทั้งหมดจากตาราง Players ในฐานข้อมูล
?>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Oblivion Remastered RPG - Players</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<!-- Header Oblivion Remastered -->
<div class="header">Oblivion Remastered</div>

<!-- กล่องหลัก -->
<div class="big-box">

<h2>Add Player</h2>
<form method="post" action="" class="equip-form" style="flex-wrap: wrap; gap: 10px;">
    <input type="text" name="username" placeholder="Username" required style="flex:1; padding:5px; border-radius:5px; border:1px solid #ccc;">
    <input type="email" name="email" placeholder="Email" required style="flex:1; padding:5px; border-radius:5px; border:1px solid #ccc;">
    <button type="submit" name="add_player" class="btn-equip">Add Player</button>
</form> <!--ส่วนนี้คือฟอร์มเพิ่มผู้เล่นใหม่ -->

<h2>Players List</h2>
<table>
<tr>
    <th>ID</th>
    <th>Username</th>
    <th>Email</th>
    <th>Actions</th>
</tr>
<?php while($p=$players->fetch_assoc()){ ?>
<tr>
    <td><?= $p['player_id'] ?></td>
    <td><?= htmlspecialchars($p['username']) ?></td>
    <td><?= htmlspecialchars($p['email']) ?></td>
    <td>
        <a href="player_detail.php?id=<?= $p['player_id'] ?>" class="btn-equip">View Characters</a>
        <form method="post" class="inline-form" onsubmit="return confirm('Are you sure you want to delete this player and all their characters?');">
            <input type="hidden" name="player_id" value="<?= $p['player_id'] ?>">
            <button type="submit" name="delete_player" class="btn-remove">Delete Player</button>
        </form>
    </td>
</tr>
<?php } ?>
</table>

</div> <!-- ปิด big-box -->

</body>
</html>
