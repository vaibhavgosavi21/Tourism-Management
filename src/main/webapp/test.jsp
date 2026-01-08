<!DOCTYPE html>
<html>
<head>
    <title>Test Navigation</title>
</head>
<body>
    <h1>Test Page</h1>
    <button onclick="testNavigation()">Test Place Navigation</button>
    
    <script>
        function testNavigation() {
            window.location.href = 'placeDetails.jsp?place=goa';
        }
    </script>
</body>
</html>