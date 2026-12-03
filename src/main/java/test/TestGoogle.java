
package test;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import mygoogle.ai.studio.GoogleAIStudioAPI;

@WebServlet("/googleai")
public class TestGoogle extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public TestGoogle() {
        super();
    }

    // トップページを表示
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
            request.getContextPath() + "/testForm.html"
        );
    }

    // 質問を受け取ってAIに送信
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // 質問内容を取得
        String question = request.getParameter("question");

        // 質問が空欄の場合はトップページへ
        if (question == null || question.trim().isEmpty()) {
            response.sendRedirect(
                request.getContextPath() + "/testForm.html"
            );
            return;
        }

        // Google AI Studio APIを呼び出す
        GoogleAIStudioAPI api = new GoogleAIStudioAPI();

        // AIに送るプロンプト
        String prompt =
            "あなたは牛タン専門店のWebサイト案内係です。"
            + "次の問い合わせ内容を判断してください。"
            + "回答は必ず次の4つのいずれか1つだけにしてください。"
            + "概略、メニュー、通販、その他。"
            + "店舗情報、住所、営業時間、定休日については概略。"
            + "店内で食べる料理、定食、単品、ドリンクについてはメニュー。"
            + "牛タン商品の購入、配送、注文については通販。"
            + "それ以外はその他。"
            + "説明や記号は付けず、分類名だけを回答してください。"
            + "問い合わせ内容：" + question;

        // AIから回答を取得
        String ans = api.getAnswer(prompt);

        // 回答を整理
        if (ans == null) {
            ans = "その他";
        }

        ans = ans.trim().replaceAll("[\\s。.!！]+$", "");

        // AIの回答によってページを移動
        String path;

        if (ans.equals("概略")) {
            path = "/overview.jsp";

        } else if (ans.equals("メニュー")) {
            path = "/menu.jsp";

        } else if (ans.equals("通販")) {
            path = "/mailOrder.jsp";

        } else {
            // その他の場合はトップページ
            path = "/testForm.html";
        }

        response.sendRedirect(request.getContextPath() + path);
    }
}
