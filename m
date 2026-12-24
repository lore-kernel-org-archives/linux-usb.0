Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139659;
	b=RZolkJ6HrFBXWra+E3outEgaf8dNm1eMoLKkast7sl9m6lo2QiFXfKszBtR8JsLJk4IP
	 hnkZuwXfSByc4RirJIoZkpD6Hvyk9CrlZej4l6UtlA6ipFV8sMhWlPVmFWI4If2QX76t7
	 aMQkp/xsykSqBJ2m44UoI8i1KzW64aYuIOOuqKnBDFy1Y3x8Is9Zt1i/ApG5vh+G3dhUx
	 J/wpF0Zgw9Pm/HF0N1aA9VbXJXpy8/erUVLmmqmtWx+YbY0+x+Q/Hwi657HqqGRt0uZDx
	 OLHHfaTZRy1l18o3d3Xzo4HkMnm/4/ic6QaPRo745gCNUIWeOp44JCIo7k97vSUeIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LKCZKJHv0WLbiGL9gftDp1aBcRaooStCbkxpG5RXBFY=;
	b=w1kZpnUgNNZuqxJ0E/lzayLO59Ao3q1u6uAttmiRwbl8wMQRpZRtakwPqwBL3bbJAIE0
	 FcU5reErSRhSaF5UCqTtc+J0lxEmpS35cs5fuancvgTzFg+IcLO9+N/nwo9RTPXQGsByA
	 1mOv99u0AXasVokb65VnYlT5XmAdFhVLVFth6DQ4OkCPYrIY6riGd/3F6JYwMZtqIeNA8
	 imejsU+FVo3Map6eb0B0+WXgvqhsQaizYQudoJtEZrqOfAlrF1dgOd4j2vX60NAJxlEVh
	 PVSJsruP9d40V20Psn3itLIT6sEId1z0AplWzht0vPpxsnPPz5wZvya4OQZFVX06a7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/cHpPOn";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213A9606A324
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 19:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213A9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/cHpPOn
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5195543eec.1
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 11:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139658; x=1798744458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LKCZKJHv0WLbiGL9gftDp1aBcRaooStCbkxpG5RXBFY=;
        b=e/cHpPOnPjyaF9bdZmVdUcni2FzYJwkZsDoPCJG1DAvwFWTxVCETY2RWH4MiwgUZ5U
         3VW7jd/xFriN/m1X5e4GtDtvi87/AE+SMANemocWsXE2P1o3CrtA9GDnT8Vu7DY7ZoBa
         uoR3u36vjHwkCShADEiXeE2/xmq8BKtJM/vh1igcTtDio6yj/tWEEnBZHbKkB27H4V4p
         BtAEKqYA/zzHRzXTOrWgCgw0gDip6WdsK7CWnCjxQWyspbPBXhJiWzVNXtNnbJvf5l08
         GeYMdfaPsZ91RfzsO285rPEOhVnhZ6wXz9c/yxruzwk170jGONaO6tUlCTV1gEpA9wKB
         lkRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139658; x=1798744458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LKCZKJHv0WLbiGL9gftDp1aBcRaooStCbkxpG5RXBFY=;
        b=YaIYEVDeNPEw8Ecc0R6Ii4e1mfmTuJCMeuqS10j9cprY2hwlg9ynB+g1ra85bulEme
         SiV0DZFeqr4a80eGfCgj1nN+aGX1MxbLvVOszTITN44jE30rYK0U0khi9mLIzf4ekEKN
         1y4fB/ICdTg7cEmcIOjgtz1u7HVn2HXMp8BYegmdja5OVzCXuqJQzC4EGqymHdzBfq4g
         FhkaD6GBnxt/2ZyCwKJwgCtk3MzTZg9GfrrH/TJ2zbESluDrqq3WuH5QwrqyXkxJZmQu
         6V8yKq0stKRHrN7B8XRuQrwZ4SKKJ/BoDstOY3bx6cXzUAXyFIKub2pOMzsYTCCX3PiD
         nYxA==
X-Gm-Message-State: AB4q+uFmwlxK2vvUU+Isp+Ph+ONcJnOq1E50eJarjIECYc919dIeF0oG
	fjbGVVBcWsQHuZThafWQkoVXhanwnFfUZ9cjafRlBQvwodHJU3MzPGu3
X-Gm-Gg: AZFdTZcen54oIudwepSgoP6uKKX702SFVtyuonhNL/gPHHGZy7I1EfjYrvUzhE25U8c
	94kO/jp/U+Dp19BXcjRY7Fd/Duq8W4BlmqQC8MHVKJUv2s+dX6V0P8McjfAeWKYns9LsoJjLhlb
	JEn/faLZvuXMgM0OftEIk05juT/Nchd4dU0VFDcPoNTOwwrNowOC+zIPyeZ7tfhcieQK+pMk7cw
	X8ceaaDwAkl0RrEy1TGN5ncfLBgo7qvVkhX2ypm0OjKmRKoh+A//M6wvvpKpzWFo9E5zpHvNt8K
	bZlu8djTM8omf+LAxdMKXw5tw2yUq1RJA9q8dL76ZxRt5PivfAdvvmhiqlXqbjQSSn3ZOuBiWXE
	Lz0IQXlJ0puT3Q5FLghK++q6Tqm8VtgbZhXYU+wQZKrZ3iAfUPCm8Z4rwPFfZcn3yXDItS7WCdd
	zjf+CN8vBNNvx0H1ZihsehQohLxD2QvmZlhnhJdAbSCmTNeMHXb5QaeaK1x4CFmcigVCt1bHQu/
	yk+7ZEUFFHinons2HikdStmKnVfmPQTHPod/G+V2uoz29VUc6TH9BCICpQzR0hs6L/qin/VYePt
	uS3FC0DL6I5oJ7Oimx6nDD6+7YFUPQ5wb1ZI3O+0R9Ux96Jd+NPm4hRjCLF5xyVsuyAKRrYTbYy
	Q8/es/exDKIkgBmkvGXyozHM7Hy4+3ievx88oVbvr6twwJdhjZVdJulYpbJIRtX+Bf27kZcSXeK
	Cifn/qHPZNcWhycFTC8ULLUmFHI3ITXtcbwTeQzWLL/T6jc5uEe/mBEoi/XB6ymWFpbPWPDQx1V
	ixuosfGAKqDpGaAVxzgWuiTQEfzMreE81LW4KYMgrky
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id 5a478bee46e88-38b278484cbmr13192218eec.7.1798139658231;
        Thu, 24 Dec 2026 11:14:18 -0800 (PST)
Received: from desktop-murilo ([177.34.164.82])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm12953178eec.5.2026.12.24.11.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:14:17 -0800 (PST)
From: Murilo Scolari <murilo.v.scolari@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] USB: quirks: add GameSir Tegenaria Lite reset-resume quirk
Date: Thu, 24 Dec 2026 16:14:07 -0300
Message-ID: <20261224191407.166240-1-murilo.v.scolari@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The GameSir Tegenaria Lite wired controller (0x3537:0x1093) is a composite
USB device (Xbox 360 vendor interface + HID interface) whose firmware stops
delivering interrupt IN reports on both interfaces after system S3
suspend/resume unless a USB port reset is performed on resume.

Add USB_QUIRK_RESET_RESUME for 0x3537:0x1093 so the controller recovers
cleanly across suspend/resume cycles.

Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
---
 drivers/usb/core/quirks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 90a7912..ad04a66 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -649,6 +649,9 @@ static const struct usb_device_id usb_quirk_list[] = {
 	/* Keychron Ultra-Link 8K receiver - disconnects after resume */
 	{ USB_DEVICE(0x3434, 0xd028), .driver_info = USB_QUIRK_RESET_RESUME },
 
+	/* GameSir Tegenaria Lite */
+	{ USB_DEVICE(0x3537, 0x1093), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* GameSir G7 SE */
 	{ USB_DEVICE(0x3537, 0x10a0), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 
-- 
2.56.1

