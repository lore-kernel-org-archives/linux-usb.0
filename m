Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690129;
	b=IQCwu6v8eUJqqkpLpFPa60o/MndU0oMAA3B9UVflfsjr0QDuRLEy6NVzhacrbB+WMXI0
	 /ez2wJbVGXMbxx/y0ifOy/m3Bs06numyZRv6GT34Bp+C90RWLWPgtZQNhnCdAEEi1fCXL
	 L3kT5FX+EmzusUtWLDtA65hYpXlW7Nvlg7Nsnr5r/aHfZdLB47eUWhe74q4QoS3HlSkZI
	 uSygBmpyoc7Vyyk0h/zmSCFBtO10bwdGDNQiCdmXQ1WHIu5Zhx1ngFeXDB0qmkeAQGZwQ
	 MUMiVZ/2u888CfgIhAry5gRO0lKAVtN7vCFY4TsZ7Rb/4XWrgnoNjmfhVI1NKM5MMFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=jihWnPAZ+3Yl0CNjs/cfFQOO+8E/t4kVZNoiRNbPA5Q=;
	b=rPjDtswTPoLq+eg3f6O6gA1SuRiwmkPXf60+5iw6qgWHWxy9SieG9fXMYsxC9yCZLIYl
	 RzjbhZucJXsnZujcrgJkn0sNRzM2wk1xqcm/HdCy1xQsewdAkfCScxbnlVA8MUuRgdoGD
	 BQnCN9ryX87GkFqhoGLmGrxQklxfs/M/xf5LtdfD9iAyjz6iiqZhRw8xGscOskaOUOIAP
	 OR40g1ErOew7Hxub4EZskL9UDBZKeYUAf5tdt+XzhONnfXcqR6+l470QbF+AlEK4+MxQ9
	 BG3cURywyDsTpnmekt/+F9iNU3HVmP9WNQT79lTvSKfjBUVLKjgnZ5CisAQc004xQkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=berkeley.edu;
	spf=pass smtp.mailfrom=berkeley.edu;
	dkim=pass header.d=berkeley.edu header.i=@berkeley.edu header.a=rsa-sha256 header.s=google header.b=lEzuAM+Q;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE795606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 04:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE795606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=berkeley.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=berkeley.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=berkeley.edu header.i=@berkeley.edu header.a=rsa-sha256 header.s=google header.b=lEzuAM+Q
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf1681so10431289c88.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 20:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=berkeley.edu; s=google; t=1798690128; x=1799294928; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jihWnPAZ+3Yl0CNjs/cfFQOO+8E/t4kVZNoiRNbPA5Q=;
        b=lEzuAM+QNoqYlvdjZUDdKvWfq3F8tq7CqAcpR/JV1SkVD983OHIVgV+5lJK4XMBLz8
         CCB5I27qcP3nfu4gKilmADJMYxlzZWkBcBFjS6hCJmXRzzlMSq3Oa9TY1xwqLK78r+dZ
         B03e6R1F8+CTdN8jjmAXugvHTANPud6uHjwI5ix4ovEtLbouZtzzUGc3q0GeIJcg9rmS
         T/MhMuXMnkYr8iMS080xkcUWPS/ESen+VudpGhb9NXOrig5cJQJTtkrvqCugZ040bTfi
         BYJkakYw0/4pdnU9yS6PKeb7WyegPIf6xCJt5E1A68plB2BgAMy7G1uRkjN2RTsFxtr4
         KRJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690128; x=1799294928;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jihWnPAZ+3Yl0CNjs/cfFQOO+8E/t4kVZNoiRNbPA5Q=;
        b=np1shiCnkxTDZ8LkQzmvR5khWJ6UzzZzY537z5QvZem3PE7iZZxS5bBq6TJjoxScrR
         uZNtkfp4Z7qUodDn5P5W7iCggBweDlFFLq/gjPn7JsYB1wSSneqAmCc01I4yIh6wxG8x
         9/yxS/sKMxegW3qBYJo6A2v+wqBX4LZBTpYsaNtBx5/vMoILDBmRdE8awytiwrcMsmZo
         wpx6hVMFv4uKZC/RDd8Q6PmgrdDZ9pko8i/c5mCRQYP9zbqSZmdcIi/w0vGXfgtgaoKw
         8Ahg0AUDH5CtRQLX85MGgGIHn/2PbTq+/5Kg9iFMidVB5kV1BhA006C9aj5VXDVfuWtD
         r/Hw==
X-Gm-Message-State: AB4q+uHx8C+5DYgL4P34mRdmU/eTB9ig1WofoDPO9GxJI0SUPSKBJ0RB
	unoFExEmDbLhGe4hyh3KlSKmVKwCZShrjUkASd0kEBsilqSVLaDf5i3+iAYc6Vc0bUJXOlOwpnV
	6FxBDcA==
X-Gm-Gg: AZFdTZe3h7jmXFSxdI3uWnKKFFRGKgal79e6rctb3YWW/kEqt1Obvp622YDlbxFyIF9
	ZYpudNUaY7uSzdkpKMuMoazOdRIUDNxCHgMcuVIfctZxvY8Hnp9XBViVHcr9TaijkIp9xI9yb8J
	pX9dNYvgey1CT03siX9ym0B9eZ6s2frM6wJ6Yc556q/EzC+t57PJdyrgRDmrt4w91Xt0ygO9zGO
	n2DFdBGUp3FtSEeghtztRLU6Ilsj3b/UJ71cuzCQjbXJ6PEuVJoEzcGsd8KQlsNlBO7/GAnEK/o
	cAfy9LUPDExCNkwyn8cAm9bEu/HHVKfOZDtVWK1AYXVeN9seQh5mffAwlIgO2TRxLL4RwhT5Y7E
	JJg+HkSlMuKhMRG8/oI/nIWsFkK4wqeBUre3Ri7pvTyPOz6gYGUw0AGoLoOjDLfpVlxqcgBcIip
	VD/vq/KFkBQh0eh21b8tyPQOeknNosB2icvfE61GOeaLNE3yxFWQ0kJDDb8+Xkvzv/OdRKZRyxo
	REXF4o0eTeJwvULUtieX/IBa0sde1xlUP7IMbU6JFsfhGsgfNDkIsO/vmlCvd7dt/dbJYmW/oQr
	fnK7JEqbjAKIQ/PWzl3EdRsHLW02SPbGwD1NG7IcNoYetY/zfi6BswtTpNJYGbdwP/8PNkMYWrm
	4P3wssPLG1tn1LF8OXzaPJEEyKcIBfktOpVS/vmNgSzjQcVYI+sYewQSS8hZK/3ByYOW0mBKJH5
	WfTJt3YxOmFpx5LczsdkyWwX5XPK6xYGpDaJmUZwXBzFxUrIgM82M9Jrr00u2sfOftmAx/gRzfX
	/Ur9iDfR3ettEVMy0tUsRE=
X-Received: by 2002:a05:7022:e887:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1c9b98bdc98mr35272883c88.25.1798690126724;
        Wed, 30 Dec 2026 20:08:46 -0800 (PST)
Received: from pc-of-theseus.localnet ([2607:f140:7200:2:696a:f3cd:9367:9d58])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm103079103c88.14.2026.12.30.20.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:08:46 -0800 (PST)
From: Nathanael Atkins <natkins73@berkeley.edu>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org
Subject:
 [PATCH v2] USB: quirks: Add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3
 for Xbox
Date: Wed, 30 Dec 2026 20:08:45 -0800
Message-ID: <bR1ln9bPQsCopUyV5fnVpg@berkeley.edu>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: Nathanael Atkins <natkins73@berkeley.edu>

The Razer BlackShark V3 for Xbox only enable battery info, eq, telemetry,
and charging state if they see a Windows like single full-length request.

The non Xbox version of this headset already has the
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE quirk set. The Xbox variant behaves the
same, both with the dongle and with a wired connection, but uses different
PIDs which are added in this patch:
  0x0a51 (wired USB-C)
  0x0a58 (2.4 GHz dongle)

I've verified that adding these two quirks enables the control and
telemetry features both with the dongle and with a wired connection.
Without them the headset does not respond properly.

ChatGPT was used to help me diagnose and fix the issue.

Tested-by: Nathanael Atkins <natkins73@berkeley.edu>
Signed-off-by: Nathanael Atkins <natkins73@berkeley.edu>
---
v2: Correct line wrapping introduced by the mail client in v1.
No code changes.

 drivers/usb/core/quirks.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 20669ade1..59301f719 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -537,6 +537,11 @@ static const struct usb_device_id usb_quirk_list[] = {
 	{ USB_DEVICE(0x1532, 0x0577), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 	{ USB_DEVICE(0x1532, 0x0579), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 	{ USB_DEVICE(0x1532, 0x057a), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+
+	/* Razer - Razer BlackShark V3 for Xbox (wired and dongle) */
+	{ USB_DEVICE(0x1532, 0x0a51), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x1532, 0x0a58), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+
 	/* Razer - Razer Kiyo Pro Webcam */
 	{ USB_DEVICE(0x1532, 0x0e05), .driver_info = USB_QUIRK_NO_LPM },
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0




