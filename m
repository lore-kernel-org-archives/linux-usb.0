Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796918291;
	b=H7jZ4Ro2/r/DyH8Zwy56AiOchW63r+Gs2XS0xlKJWDrCO7VarejVYG5pUyXDUgrJu//J
	 aCV15uHOFEB9xRIXXu1zyv0m9q7uB0YuEJUn3h9UAjh4hy1rTBI9rGwZGZXS1FNAQbzbE
	 pOTW95S+ivJtwO1SHYRm0UsAQtuNYZ9QeiuPUIBcyHwbAIJxj9fy6HUtSZ3pTJ4oNEx/i
	 tf2tjiZeE3QLBxkTwCTR+Q6v4jM2MxT+LHwrTFJwJ68xxjXCIkYBe1fH12bftERc7Qt+z
	 +AotXhpmTw81jaP2A2prn/24jlTzh7xvqqXX7ESgdZ1TXnTlZzs4pmxGzs9w25M/Rkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918291;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=STnryzTbFkmLpGoivvhuHV/hZvoyS+iZtE929ANTpc4=;
	b=ltup+pk09vYmRDUj2CEc77szn14nttYhF5xW2eq1x5qmlNGSym2ko9r1J3IFHzgYTkgv
	 5+RGjjtETh2zRBOoAGvmZdPdQPidocuqtZARq9uCZzIRLmNp4cDfaMde+WF+bCJi1Bl0F
	 h3ZnUEbNXfIIJaANoPhnQrMBNH7i58WM1NWJj6iWqAwxw3aRECTT9kXsZCvzx2eVDMVVK
	 wzWW0ljutt/NNEKBZfX8TSSzdZechWcRjJEc9Z3RSrzdzrEmqJjb6DF6ZhYjt3BAsKbbB
	 KCMg8oKQuIYX6ZC36xkJE+URUvM8eUDNf2BTKOuf/fAor88lbAPhBoUJqVBcEtOBigQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bytWaGEB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C059606A31A;
	Thu, 10 Dec 2026 15:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bytWaGEB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796918291;
	b=YrusxlQI9SLF3/NiERuRyIu8TmXPwXyz5sS4XDB1h2d2CR2mprSU6DWpm0DjzGR6vXZp
	 MoK21wBz0RxhXQCVdFcx857LdMvFBMtVyAB+PVsM2yeaHLq+23QC4MSgAfv+RKOooyaYL
	 TWKNbnvWG0ETq6Qyz2tzmM9W6lXgdyvpoZFJDXROT5IO8m6UAGw2C7lfYJnd/XQQJbwBM
	 XYvfenvT/qv0+V+JcO0M2NH2s/yNqpKLmW5A/e3yWXYmTC37hEh4vm3BJKe0kM1QA6vhj
	 W8WqldId2CjTrvBTXUTN7GktllxvrujuExZzJW7ojVQyJv1NjVPXntb04tYX7I2B+lw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918291;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=STnryzTbFkmLpGoivvhuHV/hZvoyS+iZtE929ANTpc4=;
	b=Gh3LNjY3Q6mUPzXGXyzvB0JT3S1n8V3D1HrAIGtmMuzf/Ea8PaU+VAOLpjv1zBnQLoNW
	 +M+rnwj3ezaI21UXb3hxiq2gz6iQRmifUYMcusVVF4IHLB5n+jR6n0y9+6IwE77leOVmd
	 1H7L3B+hELBv0t3GKjLhE1rPfXRxD/q87KoUgjkYKwUkB6P42bq5QoGvG2KK99AUW0ab6
	 sTu7Q02h87A0hxzcvyjUtmfuXCn/HCyPe0Qx23LT5ZBfLXFrqXu/XwZ+wd8VP4sa0egeH
	 L+Tgw9T7ofIxe7LPOjGri/+viqpaohatJV0Bcv3qa6bNuo7PV/Uyohbn7CTejADU8WA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA68B1F0092B;
	Thu, 10 Dec 2026 15:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918291;
	bh=STnryzTbFkmLpGoivvhuHV/hZvoyS+iZtE929ANTpc4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bytWaGEBnf0jaOa8CwQOXt1RVy5sBEzN682eHZw3l46qQrH4ADuniZbXCamrz9HPA
	 iyYdh4bSc7qZhSq1ZJLUyddeky59fxw7qwZOkJ1LcVXOikTuTdHwTZOXQr2OuL+ImC
	 TIZ2XU6snmcCrPa8ASVkavXCI9+rk/sAlY5JtCMfXTwgDyIU6M+fzsjA02ltdExAEo
	 ympPs50B1Ips2kUF2UsyjggKR6LghsPafK2BRBUr/+0gtmzvozk+Rjv6Q/Jkmjy2PD
	 kQmh58axHmMT+hGI2Vqi5a4Kp/kJycabZXc/BQ+NWCz7fHe3nZhGpvPvA+d5yIVqMi
	 T1YLhl1ySXtjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A37752160;
	Thu, 10 Dec 2026 15:58:10 +0000 (UTC)
From: Alexander Sowarka via B4 Relay <devnull+alexander.sowarka.linaro.org@kernel.org>
Subject: [PATCH 0/2] usb: misc: onboard_usb_dev: Add support for JMicron
 JMS581
Date: Thu, 10 Dec 2026 12:57:47 -0300
Message-Id: <20261210-add-jms581-dev-v1-0-26c6d085c2b0@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3cSUFN2s3GJTC0PdlNQyIDZJSUm0NDZMMjJUAmoqKEpNy6wAGxg
 dW1sLAJ1D7xNgAAAA
X-Change-ID: 20261210-add-jms581-dev-de4dda931b21
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Matthias Kaehlcke <mka@chromium.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Alexander Sowarka <alexander.sowarka@linaro.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796918289; l=1439;
 i=alexander.sowarka@linaro.org; s=20261210; h=from:subject:message-id;
 bh=45chev9jnMD8HwXpSMCNTkj0iXJ7zg+ybBFNQeayKrg=;
 b=GyfVNNUpZ7rqh+iHZRP3LLwf6IWTjie1eWk7w7qLopKcJwCy15QEBwV8qldR0F4v2wRo4IL8r
 +NydRVrCn1GDJlKU8G/LrutaVlr7EeLN3W392G0/IC18zTq1PD+3fJJ
X-Developer-Key: i=alexander.sowarka@linaro.org; a=ed25519;
 pk=oSYh11wid4qEzMbs6O8yuMq1qKM1+nALtONn8UHAEbA=
X-Endpoint-Received: by B4 Relay for alexander.sowarka@linaro.org/20261210
 with auth_id=1826
X-Original-From: Alexander Sowarka <alexander.sowarka@linaro.org>
Reply-To: alexander.sowarka@linaro.org

This series adds support for the JMicron JMS581 USB storage bridge
(VID 0x152d, PID 0x0581) to the onboard_usb_dev driver.

The device requires a single 'vdd' power supply and a 10 ms reset pulse
to come up properly when integrated onboard.

We had a board with this device integrated onboard behind an integrated
USB hub. When using the JMicron with SD-express cards, it would not
come up properly when the reset was released at the same time as the
hub. Adding it to the onboard_usb_dev driver allows us to only release
the reset after the hub is probed.

The timing of the reset pulse was tested both at boot up and with
runtime resets.

Patch 1 adds the Device Tree binding documentation.
Patch 2 adds the device match entry and platform data to the
onboard_usb_dev driver.

Signed-off-by: Alexander Sowarka <alexander.sowarka@linaro.org>
---
Alexander Sowarka (2):
      dt-bindings: usb: Add JMicron JMS581 USB storage bridge
      usb: misc: onboard_usb_dev: Add JMicron JMS581 bridge

 .../devicetree/bindings/usb/jmicron,jms581.yaml    | 55 ++++++++++++++++++++++
 drivers/usb/misc/onboard_usb_dev.c                 |  2 +
 drivers/usb/misc/onboard_usb_dev.h                 |  8 ++++
 3 files changed, 65 insertions(+)
---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261210-add-jms581-dev-de4dda931b21

Best regards,
-- 
Alexander Sowarka <alexander.sowarka@linaro.org>


