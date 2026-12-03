Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327660;
	b=DFx3nuUHBVVizURzNpL2tcxGYI9nEUy21/9ICtMorEVKOrqYJU8JjoIAfnX+PGtbHXZq
	 mG0GyNW5ldZhBaTvoH6worDdmzqsSu3E62KUYChq+E6hxEMSiE46GVhsVv+b9+Qx2gG0M
	 C7AWfMfmzzAJA/DtWrV/q5JUrWNQrcWM137S6/HDguGO12n3QeKvjBwbqTrYc6I6Qdxe7
	 ftlNk9/3MpziKxAPlFPvvYaqZPIPU9tWGnBRXp8fpxtAjedMdmjgYRpQD38gZ7Y5rafDP
	 mrfHgOaQtITJO1u4UDk7LKTTZV7e0i3EGTTGKKvfR2hKOxumjb9sCC7Zi6L+GEjN3Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xrLOAvpMMooY1cPRR+2U3YBQy6LiLF7CJvMzmeMzVJw=;
	b=k/SvYEolkIr0AZq6WiYRbhkjBbGZuhe8lZfXbLULXS5OTcsMUjlXibOMFQG5O1ChFu/l
	 AWQuP1HB0/Rz3Rh67NnyuyL4amwzlL8CeWu+Xls/WAPGki9QW5ZvBclWsGOkXyOFMD+Ja
	 Vi8SYeBTrOp1juJcfT8IWZWOH43A5qzNg1YhxPbx43OWKz8Wc6K1DjQPB3A+Gye2PuIAQ
	 ofeVGi7YE7seGYYEaIT2WCWsR2IFfkJSGn2aPrQGiJYeHuUyV4W2x+3pu6Pt7CMmFEbCb
	 Aql0V6boIO/09tD0bjMgbkNsozpJD9RcwdRrF2P/+WaPz2kTjkFO3LIUVFYh/at66Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YaomRtlF;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD2C606A32C
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 19:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD2C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YaomRtlF
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c523e545e45so39142666b.2
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 11:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327659; x=1796932459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrLOAvpMMooY1cPRR+2U3YBQy6LiLF7CJvMzmeMzVJw=;
        b=YaomRtlFvniWHWBQMiP6tlMrg1WePXm3qXeFr8jlpgIivPVFpb6QBkp8clXdwlDinE
         tXIF48rJOkTLyqKoAZnSGHFUWaQUikdrVAVgo2Rg2KBCwTNDhvWMNTAjsrPfknmCwSZb
         DMA9mnF5coSO1WPLVhPZRVB8XoJktyJMWrNi7a2WX7V1VYcZmMS7h8d+CDblVaWqRQBF
         0OrhdxSm/U2nR6ebbYwwu9JK8NdtV01rG9NMLEoAiXjVYcLfqv1K8UJNhsIzQORtuoV+
         03ppMB60sI5E+pVGhT+o/UR2XawOhlMM/Tpo9zfmE4pOEMZgr96n/Ctc3PHoIcsl4WlF
         IVbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327659; x=1796932459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrLOAvpMMooY1cPRR+2U3YBQy6LiLF7CJvMzmeMzVJw=;
        b=hlmX3DwitkFf1hAXuV/cL34qoIpChNryQySYngfWlRYa1pVLeX0zCGH26gibvKJ8kB
         kK82CW9YfIl+ovrsHmMShnh0ZamuiHbF62CLfpm44qLS9mwP7jdYH7kHlxNaB6inMvaj
         KH/oABVzWRYkK+iCQa04gdVUOkrmHBp4likfwurzDrOzhtIFcvcc6AucVkUEqpiPNTkD
         SFAmOPd1kmi4BMA458wwqsIzDpCpWPvTJOO4d7T2If29tbUgwo6rhoc+VKB1ROYxt9r3
         djfUFfHgQY73vqpEa4fKBP1J26A3AGbeDh9IgIUcrnY15CpnEHYOHvsgbHavxofVgOFO
         CibA==
X-Gm-Message-State: APuU4Z8FXbhbsFhYe0MQIoq/vDuGk6WM7GGFWH32KDoAsMBMcgdtoZG9
	5+J61ImlGh+tztYYXZG2/P00jMgNl8D45Xjq44uiZBhkTDPnS/848PJR+lWOHQ==
X-Gm-Gg: AZFdTZdTXjUE02rT4puIwCnuVU6q+1ulZjUyb95CVR9Y81cySsfdIWA5JekK26Rp0L3
	GNAqDKW4jhBbtZ0pNaMpNZZbidl37wE4UyD5QpnqMGASA+fc8ylEwxRmGZ4pgZRpKZ5zy/Xd5WI
	7hQLgp8p6C08T71a7YX55a3ZXvtK4J+M+voof53q63XNB7W7kUQ6lsJTPreGpf9kE6ZksWj1oeU
	npdTx/xs1+k8Sinz+ZoIakNwelTbiK6++BWbA7zzOENAHUpuiqBhkk2kh+0Cvl9j5HPUxbDqTF0
	dSp7ZRZTDtiFjuqYWPNp8e66gLR6hINO0LC11uGTZw/j9JB9Z/GUNWi78lyrEJEhFxPGWogAxVY
	u2DjrXVVDEvHXpA9Gilq+xqYGokkEqZYyJmM7d8lC518upLSUBYgJWNSSSWokontXNZAKm8gSiV
	ZgREDtZ0NsR6pZdS5Yc/EsdCK1VdD9Dc5wkGzcrfH/ekW/aDvbk+tv6nkf+WNA+a1IDQpOVy0Jx
	D78wab2MlnaLREgtRttFrXr1QJY8JK3IcAG9rNIHabygNG38hnFe4hlye4spl2U/joG7nzem5Cf
	bWnf2Lxu7lAEhwEMKtdsKkengGaGGwX6MDlCwajRjbKZQ3jBeeYj4i1AhUtGme+Ctf9sGthE1r+
	EzQRHOK6yLCi15jj1NkT/yyCkGvf0nLiH
X-Received: by 2002:a17:907:9693:b0:c52:1f8f:33c6 with SMTP id a640c23a62f3a-c521f8f36e6mr869381166b.23.1796327658749;
        Thu, 03 Dec 2026 11:54:18 -0800 (PST)
Received: from fedora.tux.internal (85.191.71.118.dynamic.dhcp.aura-net.dk. [85.191.71.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b38059bsm19011066b.17.2026.12.03.11.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:54:18 -0800 (PST)
From: Bruno Thomsen <bruno.thomsen@gmail.com>
To: linux-usb@vger.kernel.org,
	Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bruno Thomsen <bruno.thomsen@gmail.com>
Subject: [PATCH] USB: serial: cp210x: add ID for Kamstrup 1900 MHz frontend
Date: Thu,  3 Dec 2026 20:54:06 +0100
Message-ID: <20261203195406.11600-1-bruno.thomsen@gmail.com>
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

The Kamstrup 1900 MHz RF frontend module for Wirepas 5G Mesh (DECT NR+)
networks uses a CP2102N to bridge the UART of its nRF9151 to USB.

Previous RF frontend modules (444 MHz and 870 MHz) used the built-in
USB of the EFM32 Giant Gecko and are not handled by this driver.

Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>
---
 drivers/usb/serial/cp210x.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/serial/cp210x.c b/drivers/usb/serial/cp210x.c
index c3f9add98333..82dfdbd6bcd0 100644
--- a/drivers/usb/serial/cp210x.c
+++ b/drivers/usb/serial/cp210x.c
@@ -204,6 +204,7 @@ static const struct usb_device_id id_table[] = {
 	{ USB_DEVICE(0x17A8, 0x0005) }, /* Kamstrup M-Bus Master MultiPort 250D */
 	{ USB_DEVICE(0x17A8, 0x0011) }, /* Kamstrup 444 MHz RF sniffer */
 	{ USB_DEVICE(0x17A8, 0x0013) }, /* Kamstrup 870 MHz RF sniffer */
+	{ USB_DEVICE(0x17A8, 0x0015) }, /* Kamstrup 1900 MHz Radio Mesh Frontend */
 	{ USB_DEVICE(0x17A8, 0x0101) }, /* Kamstrup 868 MHz wM-Bus C-Mode Meter Reader (Int Ant) */
 	{ USB_DEVICE(0x17A8, 0x0102) }, /* Kamstrup 868 MHz wM-Bus C-Mode Meter Reader (Ext Ant) */
 	{ USB_DEVICE(0x17F4, 0xAAAA) }, /* Wavesense Jazz blood glucose meter */

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

