<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>店舗概要 | 牛タン専門店</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<header>
    <h1>牛タン専門店</h1>
    <p>店舗概要</p>
</header>

<main class="main">

    <h2>お店の紹介</h2>

    <p>
        当店では厳選した牛タンを使用し、
        素材の味を活かした料理をご提供しています。
    </p>

    <h2>店舗情報</h2>

    <table>
        <tr>
            <th>住所</th>
            <td>宮城県仙台市（サンプル住所）</td>
        </tr>
        <tr>
            <th>営業時間</th>
            <td>11:00～21:00</td>
        </tr>
        <tr>
            <th>定休日</th>
            <td>毎週水曜日</td>
        </tr>
        <tr>
            <th>電話番号</th>
            <td>000-000-0000</td>
        </tr>
    </table>

    <h2>アクセス</h2>
    <p>地図は実際の店舗住所に合わせて設定してください。</p>

    <div class="map">
        地図掲載スペース
    </div>

    <h2>ほかに知りたいことはありますか？</h2>

    <form method="post" action="googleai">
        <input type="text" name="question"
            placeholder="質問を入力してください">
        <button type="submit">検索する</button>
    </form>

    <a href="testForm.html">トップページへ戻る</a>

</main>

</body>
</html>
