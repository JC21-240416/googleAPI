<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>通販 | 牛タン専門店</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<header>
    <h1>牛タン専門店</h1>
    <p>オンラインショップ</p>
</header>

<main class="main">

    <h2>牛タン通販商品</h2>

    <div class="menu-item">
        <h3>牛タン塩味 500g</h3>
        <p>ご家庭で楽しめる定番の牛タン</p>
        <strong>3,500円</strong>
    </div>

    <div class="menu-item">
        <h3>厚切り牛タン 500g</h3>
        <p>食べ応えのある厚切り牛タン</p>
        <strong>4,500円</strong>
    </div>

    <div class="menu-item">
        <h3>牛タンシチュー</h3>
        <p>じっくり煮込んだ牛タンシチュー</p>
        <strong>1,200円</strong>
    </div>

    <h2>通販について質問する</h2>

    <form method="post" action="googleai">
        <input type="text" name="question"
            placeholder="例：牛タンの注文方法を教えて">
        <button type="submit">検索する</button>
    </form>

    <a href="testForm.html">トップページへ戻る</a>

</main>

</body>
</html>
