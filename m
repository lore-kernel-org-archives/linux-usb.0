Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391204;
	b=Lp7UF/HwPZzWojX/Ab3+gq+Yl5pSY8RRpvevmEEv5lrfLzpdW/ehv54RuEdW5LyKJjoD
	 NmNjty88WxF87BqBlS//RrPriOhs06SIfuMj56B00MUGHe2zGDAAeNPjgQvsMii7uIZVi
	 X008w2/m0bSH7nGHeY7b0nStjPtppPBJIjFlj7kRj2UfBgUFfZ1SG5uB/C7MChHI/KJTr
	 DYL3qREwR9ngf6o3/8uAHVhCQl5hfgBbg5CVg/QKrVFXieM77t1QKU5caurHppYLEldV9
	 uhzpaVqhjN/9cKI+phV5xSwb1i9lUgd2cGVHB7h8pESQ6g+Qq9R52/hfbs421iBYmYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GqbXOIja7WimaN3BF/pkysILc6DbcjcrIFdjR8Uo/r0=;
	b=fSYL1hJg52de3a4ztTqJ1rnKQi3ksu6fSqDS3SbD9FulMU0uhw2X18e8L+yVjBF/nMxS
	 KP57suntfAyJnEsexzpU52fKSL1iKLaSDui5BPScEo3OoG/BdT+839jrViN05MNNLofLC
	 86OdaGHGWNU36t3Pf5oDJGH97zo8mjXLT1dJtdPsIa6V5ahQ4JKFwJKfN5ugxwATnAgoc
	 /ufMaBLCkvKz/ou/nydMcmainthHP3xVEggyioEn3ShWuolqhQgoGHMJp7tJP7iqAWmyu
	 2gVvMdI4lqtK34p88MNQTCREgNv9tGSH/7+THU3ZU1ilKruXCOPNC8GsvOBvkma+wgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UStVa1R6;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45ADA606A320
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 17:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45ADA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UStVa1R6
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf2c07f124so6986895e9.0
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 09:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391202; x=1798996002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GqbXOIja7WimaN3BF/pkysILc6DbcjcrIFdjR8Uo/r0=;
        b=UStVa1R6jhqUL4L0TqLdeG0qlJRDipxJkiJVsQgGPmHsAzMohM9xPvI13++Zraknzl
         +p6IXYd3udm339awGiQsr22wxZDbyl1jZ0OVFdcQu6Ccn7oNrxZpFRu2n9e1Tn7PCmL1
         f3MW4W5pnRhSaewjhcczQVgTWHueCbwjE6KTK8lOwIJ+M8gLtgwlskRnNLiR6lnRnwaZ
         BRNqSPo3C67Q5n05NVnrCI23ZjDD9Niflaav3v2RS3d9NNmHirpxMncvK8eZVTDhYGCj
         KrPSZktlMsdciGsYKSqDBqT8n+mArXR0AxiXpuJbNG2CPaS4UUBm3uCV0XvQS7r+Ekh/
         2WOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391202; x=1798996002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GqbXOIja7WimaN3BF/pkysILc6DbcjcrIFdjR8Uo/r0=;
        b=lJmFMF2sfQGM5P58V+58TRqEwhdb6s5SBtLyWUOn2gNAf/rgWYRftKvJ0w6vZlCqaV
         wn3HNTuG1lTWbobZ+UxE4/SGqbS9a+qbdVRoTLXYIlGoFYLJL3ySXSEHLrjgN7n5Rso3
         8fQICA7wkMs+7cCmD7QqjQTookPNrYQUXeUt3Gmp+26l8YbOrYENADcM26U9ggNeWdgq
         mycslHfTwF6Ji2hj9GQ1J4g+beTQiWBTL3ugVBr85TK+YWOfpExvRtcCa4X5TNpJvg11
         +9tnyCcK1MOAcSfh5nmfIp9Mzg0xwPQsX3CtPEfka8upHqHPhYwJrKWc3ixq20gM/Zwu
         aXWg==
X-Gm-Message-State: AB4q+uFDzaGuS3fs3+z7UYOLk9h/fctJvea3hSBcNQiNNu51S+as3TBr
	NGrnYg0fNM7yww3FbqFnFl2xi0aDM1sMyX86hGkxLTL8NUsFhrZOhqed
X-Gm-Gg: AZFdTZdTwT6NqveXafm1gFy6tSxnzKbDVg4SZQqJjSgcU7hy/V+56Sq7ajrF3P4Vm8o
	6RysYAeE7eKA+yVfB6SNh78eB0mipk4ZRl3pUodxasbtUl3TmdaDwFHzHH0n3zGjSSj5TzA2VLG
	g3lvVZCDYGqMb6Y/kYPbeDZrg2Tk7HapUAAeIRG5kYNNv/mH47UDS2fu6WhItwcw4nWNdpO00sK
	oYHYzxOfNBGPX5ukIzaahDV0vdiGizHaaF5zitlqSUAPqWJuGyBsx+mZWtUSa7dbEIH3YOIzdef
	L6sjy43nON4bz0Bt4gtDu4jlG3fQibDPJpYrEv5VDzPVPSObPpMWbx2ghqOeSKr2KlVRkp/NwGz
	7J7SBdo5eRtYnrcPiw2LK1uUUJmDYvr2VwUNlxQ2+J3hQWfv+vWMQ3Rm7uk6ScCtwYtMW/DH/e0
	7I9vgYM93XRo+AYE53BLXxAdT4cZ5SwahIsXgE6gcNBIV/kPaJmjYtJlS7OyPpceDCH7TY/GzwN
	8yWTf5eoMUAJ72miSg3o5YrM+Qhp1ESmFLSac4TkgL56xKLQ58BZg3VCmPbskR0IDlD85LD4JdL
	t/+cz9rSu0nqp83eVCeqxj0VzleWhfiTJ+vsVzUm9MFkKnjfm1rvlm0ibUJvkYJONh2DnqkZeLP
	er8dh9SLKLoeM0pO2+aGYg4hXNobBOw18+SY=
X-Received: by 2002:a05:6000:29da:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4effbcc91b6mr19629882f8f.18.1798391201482;
        Sun, 27 Dec 2026 09:06:41 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm54788123f8f.44.2026.12.27.09.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:06:41 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: acpi: Add quirk for Lenovo Legion 5 Pro 16IAH7H
Date: Sun, 27 Dec 2026 19:06:38 +0200
Message-ID: <20261227170638.2888458-1-alex092lap@gmail.com>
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

On the Lenovo Legion 5 Pro 16IAH7H (82RF, BIOS J2CN61WW) the read
function of the UCSI _DSM copies only MESSAGE_IN and CCI from the
embedded controller to the mailbox. Nothing in the ACPI tables writes the
VERSION field, so it reads zero, ucsi_register() returns -ENODEV and none
of the three Type-C ports is registered.

Reuse the zero version workaround of the Acer Nitro ANV15-41, which
assumes UCSI 1.2. With it all three ports register, and the port with a
USB PD charger reports the partner and a contract of 3.25 A. The firmware
does not support GET_PDOS, so the voltages stay unknown.

Match the product name, because the board name LNVNB161216 does not look
specific to this model.

Tested on this laptop with a 7.3.9 distribution kernel and the ucsi_acpi
module of v7.3.9 with this change: unplugging and replugging the charger
is reported, and a phone in each of the other two ports gets a USB PD
contract and enumerates. Suspend and resume were not tested.

Found, written and tested with an AI coding assistant (Claude), which read
the ACPI tables with iasl.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Cc: stable@vger.kernel.org
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---

Notes:
    This uses ucsi_acer_ops, which the pending series "Zero version quirk for Lenovo
    ThinkPad T14 Gen 2a" renames to ucsi_zero_version_ops. I can resend after it is
    applied.
    
    Seen once: when the phone was plugged into port 2, GET_CONNECTOR_STATUS for port 1
    changed the power direction to source, although the charger there still ran the
    laptop. It stayed like that until the charger was replugged. The ACPI adapter kept
    the right state. The value comes from the firmware's reply.

 drivers/usb/typec/ucsi/ucsi_acpi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index e685b65d06ab..2070375b8cff 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -271,6 +271,14 @@ static const struct dmi_system_id ucsi_acpi_quirks[] = {
 		},
 		.driver_data = (void *)&ucsi_hp_ops,
 	},
+	{
+		/* Lenovo Legion 5 Pro 16IAH7H */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "82RF"),
+		},
+		.driver_data = (void *)&ucsi_acer_ops,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LG Electronics"),

base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.56.1

