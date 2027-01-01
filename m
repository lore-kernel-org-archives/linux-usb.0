Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832168;
	b=cgwyZxKCnnd/r6ev47Hu0Yt4wNPG/S6CJo9y8BizVmIeb98ZJTD1Ve3PxjJcfgdZys7T
	 ZiwEVQjY6X0/ml/8wsewSPrksELjblKo9chWOguhASnRNJEHZv5wVDQ9whhkW2iSxzdVX
	 KBnUl+GFb2Hhjw5hlVansGmi/PJbbKwW76NSKY5TFhFmyT/f2ioU+wuIIV1oLcvKuWgmP
	 +3A0cuJNR0eZXGwkDGF/m9pP36+2wtNIYsRK19DRVUH8j7JnuRf52C7az5C5c6S7YJ3T9
	 L9IAKEygKOMbR71zZ4naYWlDITEYgEeA0SN3MdDTmAY3t4xjbQBoTei3GFKjGhYOkVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:To:Cc:Message-ID;
	bh=op9EY7rGZubQ2dum9KCIBIpYLCzYh5CfuMjjl8ngHao=;
	b=qMTkTmjbZvtZXX+67rixZJITLrnpglJLMxaEPsga9E63lHvULwj6QQiiyGARIBNPgeik
	 ffr0iTJpZRxpYi+OiV/xJwMWKHo4Fu/X6n6YjLgB5cfsB0cTW1v6AnsKyCOwDemcTgy4V
	 CHW32qSC4NviUjOKkQR0pkR8gZ1FJ65oAHqcClO5ngL/A3l0xTnq8YR9Q7gmU9e+83zMy
	 Q9qf3Vj4KD6xoGKuVLOEn9VLpa5b8eCsFQ0kz0NfjwcT6maX1dWzgn/tZD8OhsVLrpOZA
	 hdGADEpInDS3hIVlEJNHVYAMRnwK+okAMN0fzlIwozLJLL6r2okHChurXsuW0Dl/QMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgozzAqo;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07FD606A684
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 19:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07FD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgozzAqo
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so4156751f8f.3
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 11:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832166; x=1799436966; darn=vger.kernel.org;
        h=message-id:cc:to:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=op9EY7rGZubQ2dum9KCIBIpYLCzYh5CfuMjjl8ngHao=;
        b=UgozzAqoKCOnuh7J1PPtvzbeqfesvHi8G5HQaTk04SmcNu3pAjJ0wop1N8y9Mv1HLa
         WT/b6LXH1VAwgjQmkoo0IdeW33yNG0PPK2g2D31+GLVt1LeNi0gvNVg0YTn2ZeuF1skN
         Ng6cHHB03igdpkGOUO0RIKHfpSy0CC4aKr6U/djQMnAk3mgLaljIKgFoPgZmva7tDNSS
         AnxeiyP53pObyY6tn8fCr1fFzxg9TZpGUrdUa9Z6Bd7f82OuX9CqiEep7PXZSpYAJCE/
         RY4nzqRjsbhO48Q+czgTm/C/7ErWBNpAtHhST1svRAfoU/3hFFdOB4YS4nW0meZJaPxV
         KCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832166; x=1799436966;
        h=message-id:cc:to:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=op9EY7rGZubQ2dum9KCIBIpYLCzYh5CfuMjjl8ngHao=;
        b=ABpbk6bX4u7PvIDiP+ahIcqNEQZ7Susm+CWm+LDTvb2iNxSIBdW7O84qHNWZ25Mp1Q
         y5wsWd2wT37SKgyaS4FtseUWrhrXovl3YbfqSMrD4LRYXnNe5RSPHAR55cr28QRVRD/N
         Jy1qVCTPZ6VXioztKvDU1MfpFZJVF/YsL/2pDjMSs8vsG98MAyfzcJ8IBsqVSCIJx51Q
         Vac25U2e9plk+c3lOr3PVZZajPlCdlkEm5Bd72s6FrLIOJRRDJkunYOijYkYW2ZhB7bG
         IEnC3CqCTynvy9kRyRU0YlA2X+1xqo9oTDXCe+XuUAecuxeQQ0d0Sd2iDZIMS6kE1F9o
         oC8Q==
X-Gm-Message-State: AB4q+uFpMhbkwcXdBhb2JDIxW069/vpn+NcsIg0xfgZ7tOdCE9GUdVD2
	omsmwBQGEO8h1QVaeGNGZwGG4VPmz9LAiwY4hCoC+iDVPQVdYav7MnM1
X-Gm-Gg: AZFdTZdzg9+QUr3EqL19fMKjArm92QijQT7kthA1SOjk6VgEsVHDG4r7CcnMNrGZsGN
	4PbMj9eAg1G9nUlf4UCusEK2xNLoZX04fDBmPJ7OuimHa52I7ovgrWg2k5E/c5zu8i+OaaI58H8
	zFG/RdMSDkacVprXifzdM6lr6H35NLM3NQ9uvqasWlFKe1F+QulwILWxGhfBn//DZ5fbPItpRyq
	xTE05tVzrm03kEU8HKBkJzeG8XJDBO7Zc37pl31F1P4ObOSVO2l8HK7Zr572kpaZuS+1BTy0OHS
	22BWrYsjeurPGjkka8RyVuYcvlRayc1SKq+ggEPrKUY3Ov7aHlX+gYIfP4u0oxVYuchnflO0eQx
	ZH3jvUCkWzL2RxD79D+m3cUzKX9SMNIBYWYI9728sjkqbepIjQAzZ/ebR3txA/W1HcmSgCChQh5
	gMiM/FrqTPxxxasUCDJA0SVTgdIYXim3wrAYeFt/P4G+Jp8qxrSW7sgI3TJvHToSzj/23VLzjT/
	8hy460cap313vznICmIZEKtF+H1j9xrcwtbpWzLyoNTfLi7i+rRb0V6WecXuTTPtC8ovIq8D+0s
	rgxlQ0YSn6PKw0eggleClTKvIAn7kFbekSZgMiHOepx3aqdHLiiCkeeQALX8Pc6m7vzdW6nTyRN
	QaSsJKWepiGhdb8Rzz/BPbz0GmCeIVos=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr477201695e9.10.1798832166177;
        Fri, 01 Jan 2027 11:36:06 -0800 (PST)
Received: from [127.0.0.1] ([2a0d:e487:45f:3006:762:d762:6d84:7da9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f18da294b6sm2628633f8f.49.2027.01.01.11.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:36:04 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <i.bahloul01@gmail.com>
Date: Fri, 01 Jan 2027 20:36:01 +0100
Subject: [PATCH] usb: typec: ucsi: acpi: Add UCSI 1.0 quirk for HP OMEN
 15-en1xxx
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Message-ID: <179883140792.68783.15858321292083105111@gmail.com>

From: Ismaïl Bahloul <ismail@ismailbahloul.com>

The USB-C port on my HP OMEN 15 (board 88D2) never shows up in Linux. The
EC reports UCSI 1.0, but the ACPI code never copies the version to the OS
mailbox, so the driver reads 0 and bails out.

Same problem as the HP ZBook 8 G2i 14 (8ED9), so reuse its quirk.

Tested on BIOS F.30 with a 7.4 kernel and a phone: the port shows up, PD
works, and it survives replug and S3 suspend.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
Two odd things I noticed, probably firmware bugs: data_role says "device"
even though the laptop is the host, and the phone gets a bogus alt mode
(SVID 1c46). I haven't tried DisplayPort output yet.

 drivers/usb/typec/ucsi/ucsi_acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index e685b65..5b579d3 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -271,6 +271,13 @@ static const struct dmi_system_id ucsi_acpi_quirks[] = {
 		},
 		.driver_data = (void *)&ucsi_hp_ops,
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "88D2"),
+		},
+		.driver_data = (void *)&ucsi_hp_ops,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LG Electronics"),
-- 
2.98.0
