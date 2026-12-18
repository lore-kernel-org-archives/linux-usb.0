Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584348;
	b=xqGHJ1ezLTmIRW3bKVUEhVs3x0RQGrSnmqjr+bZKPbdDJi01iHjavLDQOdtiaug4nuNT
	 GJuU4ajvkt7J1a7hrK4cm0+o85zVbAme9actE9t3v0tJ8fR4BMpoAUlx/yqSey7/I3dOe
	 XDJqjdqBFvN3H3DMMzqdXD/o35t6JRUNIHN7jRqMXjAlCCQmlJKuww5tSdykasxMXW0Ix
	 n9Z99Na8DbIJuiG+3O435L933qcCGi66gbkL+rKp6Zv+cjYV7mf3cEPsYqwReNti7Ep2K
	 QqtQb7g4avz8BVRGDmktrG6Ux/BWnVctw00V9vB4MYbFDxkRsDTDKHpUA6pfMQKbguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=6hcQqCHo0Y3gxzdN2znvzjPtTL/NV04WSaS+5mKx0UA=;
	b=iW88YF6Oo+G+zNTtfMaxVa5mpEHvir/crSkUz+vWN2rUMB9kVzit0z+BbIZh7zCyeXX+
	 98sWq2VO5mpk0Sev2fkG6hD4zVK3SvY6c0W6JVIHJtksWp093nsgBDgIRDG8IjmaGOOuf
	 tQ2HRYfZ1/3q3L/T2zuI2QRJ22Wz0fUCdZmcX1GqAfwrJe4IWvDbNj+UqkY8S9kcjlLo2
	 H0WRb3QUH4axgC+geDRkzL9L6q0TFsk96mL7SJec+qXRVaS71ML+0tHfYKt05+zeJFn5R
	 ZxssKd+r1cfFkhZClroVOp75wa/Mpvw1WvNIr0rJd7mCumbjvI/5KA2mIj4G4de58rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d484Rpc8;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB841606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 08:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB841606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d484Rpc8
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c50f64df7fso1364016e87.3
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 00:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797584346; x=1798189146; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6hcQqCHo0Y3gxzdN2znvzjPtTL/NV04WSaS+5mKx0UA=;
        b=d484Rpc82nXYuGFcI7nEzQ1dZb9Cyjy3h0FtM50A1+SpM3i9G3bcJ0uTJPLYXYkzlk
         uCcanYv3w9lJSuqgTuFGYMTEdbasAEze9G7DGMd/UZw5Vw5H8wEsrhD/O5ipu+iIOYMc
         mCl5irnrQSP8rAc2cNKf/PJ2mQN9VnUNxxG6Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584346; x=1798189146;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6hcQqCHo0Y3gxzdN2znvzjPtTL/NV04WSaS+5mKx0UA=;
        b=xHWVcBnFTV3Db3GKFaUTn4F9bMbtkt9R2NjxQAhxn/Hb4dPAcYDazWQPzp901N6yRr
         sj8tsH3oZSW/2c/VClGvdPDbSEOgo9rDVj5hUDUn/HfB1sBq6Z+5lQ7rtRsjUDXT+dR0
         2rZSFrGlv/bPNFFrzuS+PUWDLzHApbCcul/XNy9y8H1svccAM/455xtKG73wZmyJvxnL
         RQv/8WSy4ut/u2XkravpI4QId84GOdbA2vOc9c38sYzUNJrsE3QhlGWlzRMCkPFu66+D
         pX2BdiTnqkCKI4JCgK4ddfsjPcTOCgGwVNbYMuUHJIEQtcbeNFXpB+g501bUqb98QMj7
         vHTw==
X-Gm-Message-State: AB4q+uH2pPuEFUfY/CqXCs1S+eKCFjy1vA+bPMmVjbHESM/ik5+5Z+ge
	PoCVSlGwBZxCyfx5BTO1SKIWSJC/PTOsaWMy6f4RpU2h18kKzrgFNukLuDX9G1thfQ==
X-Gm-Gg: AZFdTZfTESdRWAQHwdBaHfWTmT73L7svMciWDwFDcXxa9Tk3nA9WbrUyQ/HkjLpsFh8
	ifM44S45TFZxgHZqHi0EI3hzKXXSyVaeCaitlh75qZLM3wj8k413RY86eo6MvRWPDKjSvoA5IQQ
	rvhxRlXG5XoQbG1ceQKaJo8GeBjWix4ySebLtExVj+qGcP71gL0d49K5jl0joDrxob/TX2LlnVk
	CRO0Dl/HZ1FKYKtzhsTe4X+WqSu5LOXGlOOTNhIjrhw9mg+VTh2vKWK63eMhLr98tjDXSlmrnoJ
	cHQmfxfPd848EMR8C981wSyXi51VhxJ9D4iCehos8Hrzfj6NNyL14mr+kmKwRQr1PkYkw7/kRlA
	K4MDI86c0uAiPLUUJb9OJUviO04ZCMUu0r1ilM2kZ1j0+VgFUlraDxXO0YtwNJgBFOmov5liE/j
	6MpWAMiq/Nma2NRRM1bsoiZkdmoDIt9zh9NG61PD4an8lnHLrBheejZYIj03JYUd84EFitLE4T4
	hP2L/hBu2JiuqlqXCdeLdGAgktktYsA1VleYZGbZCAZPa61bB2b4zUo8Uy922Ma0rF53xUOgfU0
	mXhV61rydfPAHkGbqQaMhSgjeLIZ/ZT3b7K+uRzZvOQ5MKzO1pwpWwGhYnPAJd/F5ryXIN0xpvp
	wBm8iuhabEQlcVbrNFdee5WS2ERpoQWk=
X-Received: by 2002:a05:6512:108b:b0:5c3:8fd0:4b09 with SMTP id 2adb3069b0e04-5c55ad8b70emr1232125e87.17.1797584345974;
        Fri, 18 Dec 2026 00:59:05 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e34csm18725641fa.33.2026.12.18.00.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:59:05 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Subject: [PATCH v2 0/2] usb: don't build of_usb_get_phy_mode() into every
 DT kernel
Date: Fri, 18 Dec 2026 08:59:03 +0000
Message-Id: <20261218-usb-common-v2-0-d8265afd3cfc@chromium.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANf1JGsC/22NwQ6DIBAFf8XsuTSClZCe+h/GA+Cq2wRpQEgb4
 78X7bXHSebN2yBiIIxwrzYImCmSXwqISwV21suEjIbCIGohueAtS9Ew653zCzNDKxt1qxulJZT
 BK+BI7zPW9T+OyTzRrkfhMGaKqw+f8y3zw/sbzpzVzCg7tkpqVFo87By8o+SuPkzQ7/v+BTItI
 kq5AAAA
X-Change-ID: 20261215-usb-common-bd56384038a6
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-usb@vger.kernel.org, Hidenori Kobayashi <hidenorik@chromium.org>, 
 linux-kernel@vger.kernel.org, Ricardo Ribalda <ribalda@chromium.org>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

Make of_usb_get_phy_mode() build with CONFIG_USB_COMMON instead of
CONFIG_USB_SUPPORT like the rest of the usb of helpers.

Now that we have an of.c file in common, move the rest of the of
helpers there. This does not give us much besides nicer code... so feel
free to skip completely.

Testing
-------

I have tested the following configs (on x86 with gcc):

1. USB disabled, DT enabled (allnoconfig base)
2. All modular, DT enabled (defconfig + COMPILE_TEST=y base)
3. All built-in, DT enabled (defconfig + COMPILE_TEST=y base)
4. Built-in, DT disabled (defconfig + COMPILE_TEST=y base)
5. PHY-only modular, USB=n & USB_GADGET=n, DT enabled (defconfig +
   COMPILE_TEST=y base)

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
Changes in v2:
- Add drivers/usb/common/of.c kernel-doc directive to
  Documentation/driver-api/usb/usb.rst in patch 2 so the moved OF
  helpers remain in the generated USB API documentation (reported by
  Sashiko).
- Link to v1: https://patch.msgid.link/20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org

To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-usb@vger.kernel.org
Cc: linux-doc@vger.kernel.org

---
Ricardo Ribalda (2):
      usb: common: move of_usb_get_phy_mode() into usb-common
      usb: common: move remaining OF helpers from common.c into of.c

 Documentation/driver-api/usb/usb.rst |   5 +-
 drivers/Makefile                     |   1 -
 drivers/usb/common/Makefile          |   1 +
 drivers/usb/common/common.c          | 160 +---------------------------
 drivers/usb/common/common.h          |   4 +
 drivers/usb/common/of.c              | 196 +++++++++++++++++++++++++++++++++++
 drivers/usb/phy/Makefile             |   1 -
 drivers/usb/phy/of.c                 |  43 --------
 include/linux/usb/of.h               |  15 +--
 9 files changed, 213 insertions(+), 213 deletions(-)
---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-usb-common-bd56384038a6

Best regards,
--  
Ricardo Ribalda <ribalda@chromium.org>

