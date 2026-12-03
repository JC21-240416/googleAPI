<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>メニュー | 牛タン専門店</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<header>
    <h1>牛タン専門店</h1>
    <p>お食事メニュー</p>
</header>

<main class="main">

    <h2>定食メニュー</h2>

    <div class="menu-item">
        <h3>牛タン定食</h3>
        <p>焼きたての牛タンとご飯、スープのセット</p>
        <strong>1,800円</strong>
    </div>

    <div class="menu-item">
        <h3>厚切り牛タン定食</h3>
        <p>厚切り牛タンを贅沢に楽しめる定食</p>
        <strong>2,400円</strong>
    </div>

    <h2>単品メニュー</h2>

    <div class="menu-item">
        <h3>牛タン焼き</h3>
        <strong>1,200円</strong>
    </div>

    <div class="menu-item">
        <h3>牛タンつくね</h3>
        <strong>600円</strong>
    </div>

    <h2>ドリンクメニュー</h2>

    <div class="menu-item">
        <h3>ウーロン茶</h3>
        <strong>300円</strong>
    </div>

    <div class="menu-item">
        <h3>オレンジジュース</h3>
        <strong>300円</strong>
    </div>

    <h2>メニューについて質問する</h2>

    <form method="post" action="googleai">
        <input type="text" name="question"
            placeholder="例：牛タン焼きはいくら？">
        <button type="submit">検索する</button>
    </form>

    <a href="testForm.html">トップページへ戻る</a>

</main>

</body>
</html>
