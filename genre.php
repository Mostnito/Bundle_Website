          <?php
          session_start();
  require_once 'db.php';
?>

<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Bundle</title>
  
        <!-- Boostrap -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    
        <!-- css -->
        <link href="style.css" rel="stylesheet">

        <!-- icon awesome -->
        <script src="https://kit.fontawesome.com/67736b8fc7.js" crossorigin="anonymous"></script>
        <!-- font -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Kanit:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet">
        

        <link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Baloo+Paaji+2:wght@400..800&family=Dosis:wght@200..800&family=Economica:ital,wght@0,400;0,700;1,400;1,700&family=Oxygen+Mono&display=swap" rel="stylesheet">
        

        <!-- animated css -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

        <link rel="icon" type="image/x-icon" href="images/favicon.ico">
      
      </head>
<body>


<!-- php session -->
<?php
    if (isset($_SESSION['user_login'])){
        $user_id = $_SESSION['user_login'];
        $stmt = $conn->query("SELECT * FROM user WHERE id_user = $user_id");
        $stmt->execute();
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
    }
$GENRES = [
  'drama'        => 'ดราม่า',
  'action'       => 'แอคชั่น',
  'scifi'        => 'ไซไฟ',
  'horror'       => 'สยองขวัญ',
  'adventure'    => 'ผจญภัย',
  'comedy'       => 'ตลก',
  'thriller'     => 'ระทึกขวัญ',
  'romance'      => 'โรแมนติก',
  'experimental' => 'แนวการทดลอง',
  'sitcom'       => 'คอมเมดี้',
  'performance'  => 'การแสดงผลงาน',
  'job'          => 'การจ้างงาน',
];

$slug = $_GET['g'] ?? '';
if (!isset($GENRES[$slug])) {
  http_response_code(404);
  echo "<h2 style='color:#fff'>ไม่พบหมวดหมู่</h2>";
  exit;
}
$genreName = $GENRES[$slug];

?>

<?php if(isset($_SESSION['error'])) { ?>
                <script>
                    Swal.fire({
                    icon: 'error',
                    title: 'เกิดข้อผิดพลาด',
                    text: '<?php echo $_SESSION['error']; unset($_SESSION['error']);?>',
                    })
                </script>
                <?php unset($_SESSION['error']); ?>
            <?php } ?>
            <?php if(isset($_SESSION['success'])) { ?>
                <script>
                    Swal.fire({
                    icon: 'success',
                    title: 'สำเร็จ',
                    text: '<?php echo $_SESSION['success']; unset($_SESSION['success']);?>',
                    })
                </script>
                <?php unset($_SESSION['success']); ?>
            <?php } ?>

  

  
<!-- End php session -->

<!-- Navbar -->
    <nav class="navbar navbar-expand-lg fixed-top">
    <div class="container-fluid">
    <a class="navbar-brand me-auto" href="#"><img src="images/logo.PNG" width="120px" class="repimg"></a>
    
    <div class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasNavbar" aria-labelledby="offcanvasNavbarLabel">
      <div class="offcanvas-header">
        <h5 class="offcanvas-title" id="offcanvasNavbarLabel"><img src="images/logo.png" width="120px"></h5>
        <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
      </div>
      <div class="offcanvas-body">
        <ul class="navbar-nav justify-content-center flex-grow-1 pe-3">
          <li class="nav-item">
            <a class="nav-link mx-lg-2" aria-current="page" href="index.php"><font>หน้าหลัก</font></a>
          </li>
          <li class="nav-item">
            <a class="nav-link mx-lg-2" href="top.php"><font>อันดับหนัง</font></a>
          </li>
          <li class="nav-item">
            
            <a class="nav-link mx-lg-2" href="rating.php"><font>ให้คะแนน</font></a>
          </li>
        </ul>
      </div>
    </div>

    <?php if (!empty($_SESSION['user_login'])): ?>
            <span class="me-2 text-white">
          สวัสดี,  <?php echo $row['username'];  ?>
        </span>
        <form method="post" action="logout.php" class="m-0 d-inline">
          <a href="logout.php" class="login-button" ><font>ออกจากระบบ</font></a>
        </form>
      <?php else: ?>
        <a href="login.php" class="login-button" ><font>เข้าสู่ระบบ</font></a>
    <?php endif; ?>

    
    <button class="navbar-toggler pe-0" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasNavbar" aria-controls="offcanvasNavbar" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
  </div>
</nav>
    <!-- End Nav -->
<br>
<br><br>

<!-- Start Popular -->
 <section class="genre-list">
  <div class="list-header">
    <a href="index.php" class="back-link"><i class="fa-solid fa-arrow-left"></i> กลับ</a>
    <h2>หมวดหมู่: <span><?php echo $genreName ?></span></h2>
    <p class="subtitle">ค้นพบภาพยนตร์ที่น่าสนใจ</p>
  </div>

  <div class="movie-list">



    <!-- 1: The Dark Knight -->
     <?php
     $stmt = $conn->query("SELECT * FROM movies WHERE genre = '$genreName'");
    $stmt->execute();
    while ($rowmovie = $stmt->fetch(PDO::FETCH_ASSOC)) {
?>
  <article class="movie-row">
    <div class="poster">
      <img src="<?php echo $rowmovie['poster_url']; ?>" alt="<?php echo htmlspecialchars($rowmovie['title']); ?>">
    </div>
    <div class="detail">
      <div class="meta">
        <span class="year"><?php echo $rowmovie['year']; ?></span>
        <span class="dot">•</span>
        <span class="duration"><?php echo $rowmovie['runtime_time']; ?></span>
        <span class="dot">•</span>
      </div>
      <h3 class="title"><?php echo $rowmovie['title']; ?></h3>
      <p class="desc"><?php echo $rowmovie['overview']; ?></p>
      <div class="actions">
        <a href="#" class="btn-play"><i class="fa-solid fa-play"></i> เล่นทันที</a>
        <button class="btn-secondary" disabled><i class="fa-solid fa-plus"></i> เพิ่มในรายการ</button>
      </div>
    </div>
  </article>
<?php
}
?>
  </div>
</section>


  <!-- End Popular -->

</body>
</html>
