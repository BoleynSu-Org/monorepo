<%@page pageEncoding="utf-8" language="java"
    import="su.boleyn.oj.core.HtmlUtils,su.boleyn.oj.server.User"%>
<%
    User user = new User(request, response);
    String cid = user.get("cid");
    try {
        Long.parseLong(cid);
    } catch (NumberFormatException e) {
        cid = "";
    }
    String pid = user.get("pid");
    try {
        Long.parseLong(pid);
    } catch (NumberFormatException e) {
        pid = "";
    }
    if (user.isSubmit()) {
        if (!user.hasLogin()) {
            user.go("Please login first.", "/login");
        } else {
            if (user.submit())
                user.go("Successfully submitted.", "/status?cid=" + user.get("cid"));
            else
                user.go("An error occured. Try to submit again.", "/submit?cid=" + user.get("cid"));
        }
    }
%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<title>Boleyn Su's Online Judge - Submit</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<style>
html, body {
    height: 100%;
}

#wrap {
    min-height: 100%;
    height: auto !important;
    height: 100%;
    margin: 0 auto -42px;
    padding: 0 0 42px;
}

#footer {
    background-color: #f5f5f5;
    border-top: 1px solid #e5e5e5;
}

#body {
    padding-top: 40px;
}
</style>
<link rel="stylesheet" href="/webjars/bootstrap/<%=su.boleyn.oj.server.Versions.BOOTSTRAP_VERSION%>/css/bootstrap.min.css" />
<link rel="stylesheet" href="/static/my.css" />
<script src="/webjars/bootstrap/<%=su.boleyn.oj.server.Versions.BOOTSTRAP_VERSION%>/js/bootstrap.bundle.min.js"></script>
<script src="/static/my.js"></script>
<script src="/webjars/monaco-editor/<%=su.boleyn.oj.server.Versions.MONACO_EDITOR_VERSION%>/min/vs/loader.js"></script>
<script>
    require.config({
        paths: {
            vs: '/webjars/monaco-editor/<%=su.boleyn.oj.server.Versions.MONACO_EDITOR_VERSION%>/min/vs'
        }
    });
    require(['vs/editor/editor.main'], function () {
        function init() {
            var textarea = document.getElementById('source');
            var container = document.getElementById('source-editor');
            var checkbox = document.getElementById('source-editor-toggle-checkbox');
            if (checkbox.checked) {
                textarea.style.display = 'none';
                container.style.display = '';
            } else {
                container.style.display = 'none';
                textarea.style.display = '';
            }
            var editor = monaco.editor.create(container, {
                value: textarea.value,
                language: 'c',
                wordWrap: 'on',
                automaticLayout: true
            });
            editor.onDidChangeModelContent(function () {
                textarea.value = editor.getValue();
            });
            checkbox.addEventListener('change', function () {
                if (checkbox.checked) {
                    editor.setValue(textarea.value);
                    textarea.style.display = 'none';
                    container.style.display = '';
                    editor.layout();
                } else {
                    textarea.value = editor.getValue();
                    container.style.display = 'none';
                    textarea.style.display = '';
                }
            });
            var form = document.getElementById('submit_form');
            form.addEventListener('submit', function () {
                if (checkbox.checked) {
                    textarea.value = editor.getValue();
                }
            });
        }
        if (document.readyState === 'loading') {
            document.addEventListener('DOMContentLoaded', init);
        } else {
            init();
        }
    });
</script>
</head>
<body>
    <div id="wrap">
        <div class="container">
            <div class="row">
                <div class="col-md-4">
                    <header class="page-header">
                        <h1>Boleyn Su's Online Judge</h1>
                    </header>
                    <nav>
                        <ul class="nav nav-pills nav-stacked">
                            <li><a href="/">Home</a></li>
                            <li><a href="/problemset">Problem set</a></li>
                            <li <%if (!user.isContest()) {%> class="active" <%}%>><a
                                href="/submit">Submit</a></li>
                            <li><a href="/status">Status</a></li>
                            <li><a href="/standings">Standings</a></li>
                            <li><a href="/contests">Contests</a></li>
                            <li><a href="/custom_test">Custom Test</a></li>
                            <li><a href="/login">Login</a></li>
                            <li><a href="/register">Register</a></li>
                        </ul>
                    </nav>
                </div>
                <div class="col-md-8" id="body">
                    <%
                        if (user.isContest()) {
                    %>
                    <article class="panel panel-default">
                        <header class="panel-heading">
                            <h2 class="panel-title"><%=HtmlUtils.sanitizeTextContent(user.getContestTitle())%></h2>
                        </header>
                        <div class="panel-body">
                            <ul class="nav nav-tabs">
                                <li><a href="/problemset?cid=<%=cid%>">Problems</a></li>
                                <li class="active"><a
                                    href="/submit?cid=<%=cid%>">Submit</a></li>
                                <li><a href="/status?cid=<%=cid%>">Status</a></li>
                                <li><a href="/standings?cid=<%=cid%>">Standings</a></li>
                            </ul>
                            <%
                                }
                            %>
                            <h3>Submit</h3>
                            <form method="post" id="submit_form">
                                <div class="form-group">
                                    <label>Problem</label> <input class="form-control input-sm"
                                        type="text" name="problem" value="<%=pid%>"
                                        <%="".equals(pid) ? "" : "readonly"%> />
                                </div>
                                <div class="form-group">
                                    <label>Source</label>
                                    <div class="editor-container" id="source-editor"
                                        style="display: none;"></div>
                                    <textarea class="form-control" id="source" rows="18"
                                        name="source"></textarea>
                                    <div class="form-check" id="source-editor-toggle">
                                        <input class="form-check-input" type="checkbox"
                                            id="source-editor-toggle-checkbox" checked>
                                        <label class="form-check-label"
                                            for="source-editor-toggle-checkbox">Toggle editor</label>
                                    </div>
                                </div>
                                <button class="btn btn-primary" type="submit">Submit</button>
                            </form>
                            <%
                                if (user.isContest()) {
                            %>
                        </div>
                    </article>
                    <%
                        }
                    %>
                </div>
            </div>
        </div>
    </div>
    <div id="footer">
        <div class="container">
            <footer class="text-center">
                Boleyn Su's Online Judge is an open source project released under
                MIT license at <a href="https://boleyn.su/source/oj">boleyn.su/source/oj</a>.<br />
                &copy;2013-2020 Boleyn Su. All Rights Reserved.
            </footer>
        </div>
    </div>
</body>
</html>
