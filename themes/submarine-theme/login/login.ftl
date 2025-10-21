<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('username','password') displayInfo=realm.password && realm.registrationAllowed && !registrationDisabled??; section>
    <#if section = "header">
        ${msg("loginAccountTitle")}
    <#elseif section = "form">
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>${realm.displayName!"Login"}</title>
        <link rel="icon" type="image/x-icon" href="https://d8aspot.com/favicon.ico">
        <link rel="stylesheet" href="${url.resourcesPath}/css/style.css">
    </head>

    <body>
    <div class="container">

        <div class="left-side">
            <a href="mailto:info@d8aspot.com">
                <img id="logo-image" src="${url.resourcesPath}/img/1big.png" alt="Logo">
            </a>
        </div>

        <div class="right-side">
            <h1 class="realm-title">${realm.displayName!""}</h1>

            <#if messagesPerField.existsError('username','password')>
                <div class="alert alert-error">
                    <span class="error-message">
                        ${kcSanitize(messagesPerField.getFirstError('username','password'))?no_esc}
                    </span>
                </div>
            </#if>

            <#if message?has_content && (message.type != 'warning' || !isAppInitiatedAction??)>
                <div class="alert alert-${message.type}">
                    <#if message.type = 'success'><span class="success-message"></#if>
                    <#if message.type = 'warning'><span class="warning-message"></#if>
                    <#if message.type = 'error'><span class="error-message"></#if>
                    <#if message.type = 'info'><span class="info-message"></#if>
                    ${kcSanitize(message.summary)?no_esc}
                    </span>
                </div>
            </#if>

            <form id="kc-form-login" onsubmit="login.disabled = true; return true;" action="${url.loginAction}" method="post">
                <label for="username">${msg("username")}</label>
                <input tabindex="1" id="username" class="<#if messagesPerField.existsError('username','password')>input-error</#if>" name="username" value="${(login.username!'')}" type="text" autofocus autocomplete="off">

                <label for="password">${msg("password")}</label>
                <input tabindex="2" id="password" class="<#if messagesPerField.existsError('username','password')>input-error</#if>" name="password" type="password" autocomplete="off">

                <#if realm.rememberMe && !usernameHidden??>
                    <div class="checkbox">
                        <label>
                            <#if login.rememberMe??>
                                <input tabindex="3" id="rememberMe" name="rememberMe" type="checkbox" checked> ${msg("rememberMe")}
                            <#else>
                                <input tabindex="3" id="rememberMe" name="rememberMe" type="checkbox"> ${msg("rememberMe")}
                            </#if>
                        </label>
                    </div>
                </#if>

                <button tabindex="4" name="login" id="kc-login" type="submit">${msg("doLogIn")}</button>

                <#if realm.password && social.providers??>
                    <div class="social-providers">
                        <#list social.providers as p>
                            <div class="google-login">
                                <a id="social-${p.alias}" href="${p.loginUrl}">
                                    <#if p.iconClasses?has_content>
                                        <i class="${properties.kcCommonLogoIdP!} ${p.iconClasses!}" aria-hidden="true"></i>
                                    </#if>
                                    <span>${p.displayName!}</span>
                                </a>
                            </div>
                        </#list>
                    </div>
                </#if>

                <#if realm.resetPasswordAllowed>
                    <div class="forgot-password">
                        <a tabindex="5" href="${url.loginResetCredentialsUrl}">${msg("doForgotPassword")}</a>
                    </div>
                </#if>
            </form>
        </div>
    </div>
    </body>
    </html>
    </#if>
</@layout.registrationLayout>
