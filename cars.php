<?php
require_once "settings.php";                       // Step 0: load DB creds
$dbconn = @mysqli_connect($host, $user, $pwd, $sql_db);  // Step 1: connect
?>
<!doctype html>
<html lang="en">
<head><meta charset="utf-8"><title>Cars</title></head>
<body>
<h1>Cars</h1>
<?php
if ($dbconn) {
    // Step 2: create SQL
    $query  = "SELECT car_id, make, model, price, yom FROM cars";

    // Step 3: execute
    $result = mysqli_query($dbconn, $query);

    // Step 4: print results
    if ($result && mysqli_num_rows($result) > 0) {
        echo "<table border='1' cellpadding='6'>";
        echo "<tr><th>ID</th><th>Make</th><th>Model</th><th>Price</th><th>Year</th></tr>";
        while ($row = mysqli_fetch_assoc($result)) {
            echo "<tr>";
            echo "<td>" . (int)$row['car_id']            . "</td>";
            echo "<td>" . htmlspecialchars($row['make']) . "</td>";
            echo "<td>" . htmlspecialchars($row['model']). "</td>";
            echo "<td>" . $row['price']                  . "</td>";
            echo "<td>" . $row['yom']                    . "</td>";
            echo "</tr>";
        }
        echo "</table>";
        mysqli_free_result($result);
    } else {
        echo "There are no cars to display.";
    }

    // Step 5: close
    mysqli_close($dbconn);
} else {
    echo "<p>Unable to connect to the db.</p>";
}
?>
</body>
</html>
