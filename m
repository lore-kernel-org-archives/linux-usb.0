Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227348;
	b=MxPIgdDFLVYJV6+K/8BY6UcqkL29FkEDsjy8Hkf6dJhvU6yvWv6mBuROtIavy29ZkUdC
	 PzWNHTJzD9A8c1/LiAVs7oTa1GNZriEPlojr5HK+nipVlfrCWAcNTEQu6U2blAxG+1Ght
	 y+a9VnTB8HGV+tgpl3EiTo1C+GvwfAY6FkpdUflNCOIxwMFXVzvM113TDokhUJnNpgGOU
	 r9X/tOYzz/3q6YGaJAyWOLvipD2zKq7H/7g0YcsjqDtTeR3FYbXQIpae5sG9mJaOTuq9Z
	 w96gqWurb9VMlDMB8vgROd1KevHEqqGxOzd7DPbziFw6ejBIeRvW0npV6+iHH63+t0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ZouGIoOuV38aWtG4EJZ0S3Z/fAokVZf+0clej1mrG8=;
	b=dgxcX4M7MRknHDJLckXSocVeQr3jFUC50Cup7h4qqaUKLc9Q28Nv01GGZ1A6Wf2EDy1J
	 vu7zQ8rEUsAp7gPU0jAVuqZpZu6CpUOJZzUc6sUWLTdugXJ+sSTEqAT3UU8aaoCdI1/3/
	 KQFScYez15vmExq219BRIacRJkBIS57WcC/CbSh/6T1B8XrsX6v2CzcCUwZAbDqeqHWNK
	 9qTb90LUoevBlmZOCz9xWL8lsUMp2Pz5nyAxGBPiR2heKxmGCmnBlyU0EzFKO6yarQa6G
	 gj7MOiU6a7e3dR0b7V3+watsq3oAl2HFM6vuo/CDpXAPyOsQKHFJjGL6/K5MfruEFXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFl5qgk6;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7980C606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 05:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7980C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFl5qgk6
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386a2dc17adso318909eec.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 21:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797227348; x=1797832148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZouGIoOuV38aWtG4EJZ0S3Z/fAokVZf+0clej1mrG8=;
        b=TFl5qgk6iNLjmokKZoskeuD+Aor49I0EoAIAUbrPimpgg61WAOXl9oW6fTHn22tUso
         ALHoyHlp/cHEvjLcpIRE+O4QaAIdxxJjEja4ydUVRAQe2t5NA54oMUU9dteoxGJn6CrM
         4MLsaHq8NZ0rlnEvqUQ2sDc0Q9A8fQf0ByY0jJ+3/7BcL6/F1IjeWvA7OMQthkweF1EI
         UTVLWn22Tq87Qh3ZGQ5oDAGI+VeTjkzyUZgBruXNa9OvM9uKRWTIYEOmip4HA43sBcPm
         TLoISiZlvDlvm8zs1ytCLC2DTeHEVWA3d9G2do1a81ZU/tksyGm97XsgW/NT3uZ71Q+N
         XnjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227348; x=1797832148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZouGIoOuV38aWtG4EJZ0S3Z/fAokVZf+0clej1mrG8=;
        b=EbNIM370xYEF/6jrTZm0SI7R/DDBdNNWCUueWP3lOG3ya3NvDQyd7HgyCcKRIX32yz
         ys4EOBie9bDB/WjFi9XDwFfUbzcuRGNMMxpsfEVhF8MvK5E8CHdLQhPpUAJRtv0ugdXG
         VyUpYNPH275/l0vyjd/pGzajFzo8xnf7o74MHGCKPsOVsWtCQyXa8VrldXKxoOvCY5/G
         RaNpELo4kTV1sF3+kDvE2qOjLvrNYexZO6ieK1yJzCKQXCqmVWONjhqEoU9L+/u88Vg9
         5TkiC/IYX1bf5xJn0pKQhPrehnQhliJL9BANZKNU/6ityCZHwTCB1/0+4+VkvfeqSCh7
         BBnA==
X-Gm-Message-State: AB4q+uGau+MEqOFsT7Nbyf8IrrvowTWM/e7wtMvPv/6wL9R0kDUrx3V1
	LyTI/bzs1mOnj5lrI6AuBjXK27WY9l3DY33dTt7omb30pRhsFsVxQO2mmh6hyw==
X-Gm-Gg: AZFdTZfIHQANYpQ6k9vTflyDI4TJL52fB8F0WSB0pNsmcARo1Gpg5Yw86HrEtetl62t
	h7NA4eToCUtd2omJbWRckbD7Xey+CbjWN0U6AjJdJ6lXZTiA3+ez0+pAhLq5j3yiBTfEao+cT1f
	xvgbe1E2TaX32lXMJRVa0c4IykiCe7iGBbWQU884Wp+uy0CIcysK3ZAfipAK93+rXhzqeRr03SL
	i9mG8rSheKGW/c1xd4zBToDOmk17myUNGf3V7D7wzCsB89cRN9XtDl5sO5IogK7LqUtD/LB6tZQ
	AS129VcJC2qbobf5c2b2lcbghl/g/eU+dmRK1KlKpiGt2bBa2qjMb1ZxOqBWfTXivoyx53Mw6e/
	HsWAiuGnWHx43eh9Xylj7ACHuV2M6aMPDT4ULU1XXUe/31GV86RZODI21gQaJcKqwmzTcXGrUQU
	ag9d3R+g2kh0WpmB+5YytSlK9TN7K0dznESq07/e0eAB/jIVsJlgJ3kqooGVxxGadQoVuCm86Vt
	uqoshiMWOwH7ksblsXn757KLzNNPj5eYtfWsLXA8FsOGIOSoXY1yF+UlOT1+mqFi8cr1pkq9URK
	vOxI0yhuPlIprvLr8C5yioXaGurI9YicBd5iMR+ujn0+uHtQarDK2A==
X-Received: by 2002:a05:693c:4018:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-389f481710amr8774082eec.1.1797227347595;
        Sun, 13 Dec 2026 21:49:07 -0800 (PST)
Received: from tdesktop ([2401:4900:1c54:6b29:7656:3cff:fe86:aa33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm22504156eec.24.2026.12.13.21.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:49:07 -0800 (PST)
From: T Saha <tsaha231003@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	T Saha <tsaha231003@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] USB: quirks: add USB_QUIRK_DISCONNECT_SUSPEND for YSPRINGTECH mouse
Date: Mon, 14 Dec 2026 11:18:37 +0530
Message-ID: <20261214054837.25070-1-tsaha231003@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CANywZH2Rixcpj_42MNGjo_QvwOZRXfoT=g2xKQSJ7TsVDzYwqQ@mail.gmail.com>
References: <CANywZH2Rixcpj_42MNGjo_QvwOZRXfoT=g2xKQSJ7TsVDzYwqQ@mail.gmail.com>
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

The YSPRINGTECH USB OPTICAL MOUSE (10c4:0005) causes the AMD 400-series
PTXH xHCI controller (1022:43d5) to abort S3 suspend with -EBUSY (-16)
when ACPI wakeup is enabled on the controller.

Adding USB_QUIRK_DISCONNECT_SUSPEND resolves the suspend failure and
allows the device to re-enumerate cleanly on resume.

Cc: stable@vger.kernel.org
Signed-off-by: T Saha <tsaha231003@gmail.com>
---
 drivers/usb/core/quirks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 90a791268..d6cca6e72 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -501,6 +501,9 @@ static const struct usb_device_id usb_quirk_list[] = {
 	/* Sony Xperia XZ1 Compact (lilac) smartphone in fastboot mode */
 	{ USB_DEVICE(0x0fce, 0x0dde), .driver_info = USB_QUIRK_NO_LPM },
 
+	/* YSPRINGTECH USB OPTICAL MOUSE */
+	{ USB_DEVICE(0x10c4, 0x0005), .driver_info = USB_QUIRK_DISCONNECT_SUSPEND },
+
 	/* Action Semiconductor flash disk */
 	{ USB_DEVICE(0x10d6, 0x2200), .driver_info =
 			USB_QUIRK_STRING_FETCH_255 },
-- 
2.53.0

