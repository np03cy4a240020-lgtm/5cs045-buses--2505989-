<?php
require __DIR__ . '/connect.php';

$errors  = [];
$title   = '';
$desc    = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $title = trim($_POST['title'] ?? '');
    $desc  = trim($_POST['description'] ?? '');

    if ($title === '' || mb_strlen($title) > 150) {
        $errors[] = 'Title is required and must fit the title column.';
    }
    if (mb_strlen($desc) > 1000) {
        $errors[] = 'Description is too long.';
    }

    $maxSize = 2 * 1024 * 1024; 
    $allowed = [
        'image/jpeg' => 'jpg',
        'image/png'  => 'png',
        'image/webp' => 'webp',
    ];

    $imageFile = null;
    $imagePath = null;
    $mime      = null;
    $file      = $_FILES['file'] ?? null;

    if ($file !== null && $file['error'] !== UPLOAD_ERR_NO_FILE) {
        if ($file['error'] !== UPLOAD_ERR_OK) {
            $errors[] = 'The upload failed. Please try again.';
        } elseif ($file['size'] > $maxSize) {
            $errors[] = 'File is too large (maximum 2 MB).';
        } else {
            $finfo = new finfo(FILEINFO_MIME_TYPE);
            $mime  = $finfo->file($file['tmp_name']);
            if (!isset($allowed[$mime])) {
                $errors[] = 'Only JPG, PNG or WEBP images are allowed.';
                $mime = null;
            }
        }
    }

    if (!$errors) {
        if ($mime !== null) {
            $imageFile = bin2hex(random_bytes(16)) . '.' . $allowed[$mime];
            $imagePath = __DIR__ . '/uploads/' . $imageFile;

            if (!move_uploaded_file($file['tmp_name'], $imagePath)) {
                $errors[] = 'Could not save the uploaded image.';
            }
        }

        if (!$errors) {
            $stmt = $pdo->prepare(
                'INSERT INTO resources (MainTitle, MainDescription, MainImage)
                 VALUES (:title, :description, :image)'
            );
            $stmt->execute([
                'title'       => $title,
                'description' => $desc,
                'image'       => $imageFile,
            ]);
            header('Location: index.php');
            exit;
        }
    }
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>exam-citY</title>                            
    <link rel="stylesheet" href="style.css">             
</head>
<body>

<h1>Buses</h1>                                     
<a href="list.php">bus_name</a>

<form method="post" action="save.php">                    
    <label>Name:</label><br>
    <input type="text" name="name" required><br>          

    <label>seats:</label><br>
    <input type="number" SEATS="1" SEATS="2" SEATS="3" required><br> 

    <label>city:</label><br>
    <select name="CITY_id">                              
        <option value="1">Pokhara</option>                     
        <option value="2">Butwal</option>
        <option value="3">Dharan</option>
        <option value="4">kathmandu</option>
        <option value="5">chitwan</option>
    </select><br>

    <button type="submit">Save</button>
</form>

</body>
</html>