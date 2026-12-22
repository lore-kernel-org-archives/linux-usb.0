Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962262;
	b=peeHGX/6xn4xfLn1dYh7QKqgchXlTMxxDL5BCKEOgAZNQYqP7beLek7+dK/A5MgEDVnj
	 DLfpboZPaYZynMHfrcj64ay6SnvF4SKrecaYGKUEeI/qUOg+LOzUD59AESn4H9F/LgB0o
	 L9/z6cfOp0DLNJDoDGjUOfKQvKZlGXjPjdAeKttyVWofEN35TnuywCD6HILCRF2NppYvj
	 pfCqK+n2tJ+OqHBHfkgrhOZnldmKigUpbUp+Ec/GEp7asn1WFJYsl/3LulLoCWD+L1yrE
	 XfzTqulyoXL6LvuzfwIlKsvGw2QGVg6PtEUJ6Khgs1e39yzCSMFXIKQSjyYzPnWJ40A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xe92A/fM/hbBR0jUl5e0jYKJ9cAmqKnqsSgpPD05sCU=;
	b=ZFBF0DxNHrkrDB1SGsDBHMri8BUcE6bPh5Kml3eA95aT+Ha1cWhHttUSr2rMVpOsCbTw
	 Ogbpiprq9udDkFJdbSfwTEOLLwV63EHl14GVTvCao3sqb4Pd/qJt6169pKKXHGzL0JUg4
	 it5zMwzO5q+A+LEmwEh9uox3MOBM0qnyJU00lyhxwucpdGjq2gjUDi5B4i5ZrO3Ml5hCJ
	 Jz3BgJxQuouJDtCo2G95hkZIK7ZUSufNpuDb1yzDLs6k5l/gGyT/BD0S5gv37oq7fADkI
	 pRU53RcTFLcd3xqTXNg1ZnX+ti5/JNkoK3Ky/09JKt8RVviMIdCctzGY/Xzp4kkkVmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyWKK5fS;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860FC606A6B7
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 17:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860FC606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyWKK5fS
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so681649f8f.3
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962261; x=1798567061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xe92A/fM/hbBR0jUl5e0jYKJ9cAmqKnqsSgpPD05sCU=;
        b=MyWKK5fSKeNzuM+q3/nBOGmkUAB3mWDXcvdoYWZptJHIOvEiGkBof13/Od1SMUd/RU
         YtAA/TIqx8f2gmbKuJemnP7txt8Si3czIAmGu6zKwVH/BJwIpIp8ULH3WB0rf1jZMHbu
         lhfYLSjFRnNLAVUDaEg3s8hBvUDfY0KpqtLEz34K8rPkDa9ar1YJ0jaLR6BPpQKfcLVk
         sfzS9XmBhUd3fdOaEAXAaHdMR2WTjLH6lIY+VJp8NYkxC1wiSZIv2Ea00GIVNexYDIgZ
         JRl/NEi3eMGNW8PjloaENKdcqZ2h/9zFiRgxEo9i8QPcoPUoCI1jKOU8bdzFLJl4P12M
         QjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962261; x=1798567061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xe92A/fM/hbBR0jUl5e0jYKJ9cAmqKnqsSgpPD05sCU=;
        b=bZYOTL57kn7wqW8U1Ws3RJozmPLiLjkyhi6cgU4JugnU5u+4KpE5aMcLmCw9f3usco
         vsJjIsVGicqxzKcFnntHEG565mgXUuihGLSOvcjJ38MVvSdgishCxJBYuD5OLcSZkplP
         RVNZxgLQD+iKD8RiYk4vqQUoLguhiVjBBQFJ0xhw6JzwfTt1PPumpCyNY64uhiNnZfhX
         Aaatdzqy8RpNUjKqHNX0OIUhHWk40PTc/9T8EaX5eA6CWgn91yzM1QHXjraiwvBGsi7C
         ZOa0gUy5fPQzNu2WIGf5gEAiYGZxDNn/E97VsNOOwb9a4lTYqv2qLn3pijv8dQILnfJ/
         C+tg==
X-Forwarded-Encrypted: i=1; AL+hErFFoafyC3SFEVNBZa3sXy/SUAcC173by2LahWOek2N5YN3kaceEN63Al50Ffdlbt513Hx3bG2u3PRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/K0wXZZMF9CDQN0+E5gnbqjmVB8Q1sJQeGpjJZ8JM4eHZKcX0
	y3QWph3VuRLwasN3qPl3SvhXcj/9lxWkJXy779nFf8BrMjA8WgAI0YgQ
X-Gm-Gg: AZFdTZchMgaRXIt+oXjKqCgPRhZflqj1w7jlhvUfwYTyV98AGhi9tZDMcfavWdp5Kda
	pm2W9tHyVBh+VxfIzZfefHOZ5/+rApTGRCLCoN6ZLSiktnHb5YIjRNOxCtjcuF4DXQDgVxqwzgX
	FS2z0VDo7h93V2rqqZbWsuNvDD7JLcrA5mcZYR30AwYIjlVjiDFq0ywwWaMojlTQ+Ins/sT/0/B
	bGpzo2yY5tAUKrGvlBFsecQspRKve8kfFY/155jAs7mVa4oYnX1JrnCmkFOENHENMv/i3d4jkbK
	CLrr1dNmtcCRa4BvJyTykiyV56xbtmPBo9kculDK2gEIolCvfFrbaW0lFYun2xii71WQlT19XmB
	MVH9A+aNtag2jZ3p3iKYsDkoI1wqGA3tfnDz9K8amh0ad4hx8MSSsnrfDaaym37g2efHCKgj/jI
	UpsR+EkVqAdM39U59/2GdmIEs+208cn5GUjvm20oZ4r2FT+XFwH5fVhE62zKB8qv2AMyH5r0EaM
	Q8mYQvuNwKrk5by6jAqeZUHLhoK7oIrMNAHKpLuAeKtGUWiz5llAdZKtRCcLXbKvx8SMKMACTd8
	eq+6m0TUiWnLFjOxSjCVeaopG67JQi5ewNleQwU71cyU1A5wkGvHd/ur4MhiuR3UH/s8AE9ORvd
	Tfogs8xwW0zntvpWR1skNOmfm06YZ+EKf6LZKL+8ZjDWwi6rfH/nuiSKu8QxUkiDC0hxmv7QvtI
	vO//e6GImVlgU01Rl1v6v9sf0TaTvTNQXkEYzIrjabqPsDeULjhYGP+zMxlVD3
X-Received: by 2002:a5d:5f86:0:b0:4ef:eee0:245e with SMTP id ffacd0b85a97d-4effe7bc613mr5683413f8f.37.1797962260924;
        Tue, 22 Dec 2026 09:57:40 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:40 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 6/7] USB: serial: ch341: do not log -EPERM on interrupt urb resubmission
Date: Tue, 22 Dec 2026 18:57:31 +0100
Message-ID: <20261222175732.58496-7-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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

ch341_read_int_callback() logs every error from resubmitting the
interrupt urb, including the -EPERM that usb_submit_urb() returns when
the urb is being killed or poisoned, as on close and on suspend:

  usb 1-1: ch341_read_int_callback - usb_submit_urb failed: -1

That is not an error; cdc-acm and cypress_m8 do not log it either.

It is logged when the interrupt urb completes with data just as it is
being killed. That has always happened now and then, and it tends to
happen more often with 32 read urbs (as ch341 will use), though it
varies a lot between boots: opening a CH340 while it kept receiving at
921600 baud, reading for 0.3 s and closing it logged the error in 2 and
0 of 60 closes in two boots with two read urbs, and in 12, 1 and 0 of
60 in three boots with 32 read urbs. With nothing being received, none
of the 60 closes in any of these boots logged it.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/ch341.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/serial/ch341.c b/drivers/usb/serial/ch341.c
index 569f4aede..e1b417c80 100644
--- a/drivers/usb/serial/ch341.c
+++ b/drivers/usb/serial/ch341.c
@@ -799,7 +799,7 @@ static void ch341_read_int_callback(struct urb *urb)
 	ch341_update_status(port, data, len);
 exit:
 	status = usb_submit_urb(urb, GFP_ATOMIC);
-	if (status) {
+	if (status && status != -EPERM) {
 		dev_err(&urb->dev->dev, "%s - usb_submit_urb failed: %d\n",
 			__func__, status);
 	}
-- 
2.54.0 (Apple Git-157)

