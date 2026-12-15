Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295887;
	b=5ttRMQWFCcrotevjFW9Wy/HbSkrng0y+Szt65ooObrU7McQ2cZ03XZr66rjJcWGkJ2I9
	 6gKYUZ4AjaGgIv/FcN+vl5ElU4H/TahEdvdQ2Bxx1JExU7p7K0KsTiC3/SGq8NSD7rQVF
	 XCciGSHOxSTt65dVYIuq+FyBqd1E2UvZba7+wxIrPSk7evyz09e4zy60+pcOCOWfdGzx3
	 9I8NLYGxtk/bPLvVB6pVT5pc+DM01cE+8v00YPDC22PoH0GdMYiDxbJijemdNPXx78GJ0
	 u5VG046ao5Zv5EgHRXB5AdFJYpgMyYC59GNHNUI6B8eza6LiHtBNASO0MthGbZJGfSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r+H6X8usYi68JHJbZ85AlbRfp3zDTCXYJyCMLlD9MCQ=;
	b=F2/ebpfU2fyce6vr9zF99ZNneO+mKFCi4kZoFyRWgSaUO1xX76EEACoFbnXsbufHQ5ye
	 LzI9GLoju1FonqXODggpYXX0pA7qYPprsKBak30hLPP4T8DrtNg8/hsq5PhuNYNmOR+Jk
	 K32QpPFYIRpKd65YMLdlqTNb37NGDYruh/kf7LoKhUP39M1cYiYofzvaEcJbSv0AmlIIK
	 hTaEIl3s36ao0zjnvjthtjxyZ3Rh8WewXbL1FDeIk1CH9TO0nsWMjxXP+RE/gNohECnnm
	 YjAdQeitTD9uzR4y5+w0/YsboPQDrlAipUTmro5yGpeWbB0ggLajm16pAtUFIwSUtbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLRnUlSV;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCB7606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 00:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DCB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLRnUlSV
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so75851b3a.2
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 16:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797295886; x=1797900686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r+H6X8usYi68JHJbZ85AlbRfp3zDTCXYJyCMLlD9MCQ=;
        b=LLRnUlSVGdGpSl2sTibtuVGEcVYe41sJREIPjY3cSL8GGr6YFsVWpPHzTAMtBiMUDl
         yezQrArSpTUIY5j3kO51qBlprksgVqMZ7Zwp8lrxfjikFQboeuBarMCC9+9dJL9n29v3
         UwqmNHef8qNXtfvL46a1YIadjdBmvsMAd5s78Y6gpJWXxE2YuYchaCYef3Tg2w2Jsk08
         e9eQJYxkhzwkIJ8bGdIeUV+yvNlc8xO7s98dzPkGLFXEexTBieJQNf0niGCVeCaRJPDD
         enM3dJVfjggfy3ewe++mQvhhDvD5lXz3F3oT0FfOy7brGKd4JKSqfzP5F/IAIgYC+tAb
         kdMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295886; x=1797900686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+H6X8usYi68JHJbZ85AlbRfp3zDTCXYJyCMLlD9MCQ=;
        b=zVjWBk17/+NMUdLi3RHy3yItjoT/l0HDZIGwSXbLZAIYaDJ/nyS8pGd/FV0toBqogp
         S2NGvBF3BG1H5ifSEdKbwBFNgB08o2WJ6QNzXxeTE8NPM9sqXwlDQU4Xy3z429R88zX+
         EX0lujG8wJToGIGz3CdQHhcsOKIlBRZ6YOkein6buYd1vBCVpFw7N9wpXxj+qJ0pAYOu
         zaohzTrBAtb3im+qGbVKBywLOlhTID+NbReAibipWpnTxRxNq0LZ12YpfxXVqalEyNg9
         L9u/2qKL32jPVo1uPQcarhj5nGF1C2r+L2UDWMjkyxlbuNIMMt9aP4IjFyXVyj/CCTiv
         Qayg==
X-Forwarded-Encrypted: i=1; AL+hErEhY55DvZApuY6yY4CBXsYXgVRPrZjFeWv0IvqdXwtPlsAg4pKBUwLYAOnNUj4f/OAOiqFkimevi+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlGfjJLXK6Q/5oq8ZT44J0WAsaMZk6qTkaylXXDd8oV95jyoHp
	Y5eBDYsGQUlYPoWGleC9jEChMem3mPL9rQ28mUhAmpDySeikwHVPvuKs
X-Gm-Gg: AZFdTZd2fzcQvHwLa0eVLDWTC0xMs6RDAE7rdnktHvFVQcgegtSAeCv+b7GNThFPjgh
	HfRLRJhpGiRc0BIh3wwoFwXH8aDRPdxk/favMhixjV8d1e9e4HuMvrqK011AoFUqb3htSHcHHXp
	gzlf7LCDRo9VeB4xdueyOdfgENu+RDWy3hoRdWqVmXdFOHwjGs3vNBl76itcaBepwZGbK+FfaaT
	nh7WLFpQuh+h8Ki6VifrBbQVfWzEoIpDnbQrLdeKtNSCwkPKi7oncqdiY+b0Y4mgXsAyn9ZY99K
	S1zCExSMDmyqJfwy1UH7cfc3rKpMhDq4ffNfoeFpL7JUpvwQuHo6r8x29iGKQsQTxHqhNSe2xV/
	jaTAPQgjQqABCaRqW5N+qX88vR9AJtC52PzN8Tk/e2HXpKFxqzI5hnrBPcKEzLImoCSC9fp2R0S
	Rk0waLelaXznJnUssbkkK7qejnOH6iJqPm2dgqiSlRRkmFcunscwEfNHQy4CpEbiaLcRoqzpd0s
	nu9aBJ7XyEbZVG/1sUFV2QljPKrTH20kr7b02ahD40AFfisSFX78+YAjMSyTKrIWlgw7d5v048z
	Q2qhBOwWGnY=
X-Received: by 2002:a05:6a00:4c19:b0:8e3:dad8:c440 with SMTP id d2e1a72fcca58-8ef4e76ca59mr386906b3a.18.1797295885753;
        Mon, 14 Dec 2026 16:51:25 -0800 (PST)
Received: from localhost ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm67944b3a.38.2026.12.14.16.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:51:24 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	Pooja Katiyar <pooja.katiyar@intel.com>,
	Shunbo Shi <shishunbo@cmss.chinamobile.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH v5] usb: typec: ucsi: recover from silent PPM completion in sync_control
Date: Tue, 15 Dec 2026 08:51:15 +0800
Message-ID: <20261215005115.1796127-1-acelan@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>

Some firmware completes UCSI commands and sets COMMAND_COMPLETE (or
ACK_COMPLETE for ACK_CC_CI) in CCI, but the notification never reaches
the OS, so ucsi_sync_control_common() is never woken up.  The driver
then waits UCSI_TIMEOUT_MS and returns -ETIMEDOUT even though the PPM
finished the command.  When this hits during initialization,
ucsi_init_work() fails with "PPM init failed" and the Type-C ports are
never registered.

This has been seen on several Dell laptops.  The EC logs show the
completion event being sent, and reading CCI back after the timeout
shows the completion bit already set.

Fix this by reading CCI back from the PPM once with ->poll_cci() when
the wait times out, and passing the result to ucsi_notify_common(), as
if the notification had been delivered.  This reuses the existing
notification handling instead of open-coding a second copy of it:

 - CCI is ignored while BUSY is set, so bogus completion bits reported
   alongside BUSY are not mistaken for a completion;
 - a connector change reported in the polled CCI is dispatched rather
   than lost (on ucsi_itepd, ->poll_cci() also consumes the pending
   hardware event);
 - the pending bit is cleared only if the expected completion bit is
   set.

If the pending bit is still set afterwards, or ->poll_cci() fails, the
PPM really has not completed the command and -ETIMEDOUT is returned as
before.  A late real notification racing with the poll is harmless:
whichever runs first clears the pending bit, and the next command
reinitializes the completion before it is sent.

->poll_cci() is mandatory (ucsi_create() rejects ops without it) and is
meant for reading CCI when notifications cannot be relied on; update
its kernel-doc to cover this use as well.

Fixes: 584e8df58942 ("usb: typec: ucsi: extract common code for command handling")
Cc: <stable@vger.kernel.org> # 6.14+
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

---
v4 -> v5:
- Address the sashiko review and Heikki's request:
  - Feed the polled CCI through ucsi_notify_common() and check the
    pending bit, instead of open-coding the completion check.  This
    honours UCSI_CCI_BUSY (bogus completion bits alongside BUSY could
    otherwise be accepted, and a BUSY CCI could then loop through
    UCSI_CANCEL), and dispatches connector changes instead of dropping
    them (ucsi_itepd's ->poll_cci() clears the pending hardware event).
  - Treat a ->poll_cci() failure as a timeout; ucsi_itepd can write
    *cci before failing a later I2C transfer.
  - Drop the NULL check on ->poll_cci(); ucsi_create() already requires
    it, and ucsi_reset_ppm() calls it unconditionally.
  - Update the ->poll_cci() kernel-doc.
  - Commit message: say UCSI_TIMEOUT_MS instead of "5 seconds" (it is
    10 s since eb4573cf2fd8), describe the init failure and affected
    platforms.
v3 -> v4:
- rebased onto usb-next (applies cleanly, no functional changes)
v2 -> v3:
- rebase and resolve conflicts against v7.2
- Invert the post-timeout completion check so the empty "silent
  completion" branch falls straight through to out_clear_bit instead
  of being an empty if {} with the real logic in the else, as pointed
  out in Greg's review.
v1 -> v2:
- Add Cc: <stable@vger.kernel.org> # 6.14+ as flagged by Greg's patch bot:
  the Fixes: tag targets a commit already in released kernels, so the fix
  must be nominated for stable.  Scoped to 6.14+ because poll_cci only
  exists from that release (absent in 6.11-6.13).
- Guard the poll_cci() call with a NULL check to avoid dereferencing a
  NULL function pointer when a backend does not provide the op.
---
 drivers/usb/typec/ucsi/ucsi.c | 11 +++++++++--
 drivers/usb/typec/ucsi/ucsi.h |  4 +++-
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index b8a6ed0d5aa7..f9296e486ddb 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -92,8 +92,15 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 command, u32 *cci,
 		goto out_clear_bit;
 
 	if (!wait_for_completion_timeout(&ucsi->complete,
-					 msecs_to_jiffies(UCSI_TIMEOUT_MS)))
-		ret = -ETIMEDOUT;
+					 msecs_to_jiffies(UCSI_TIMEOUT_MS))) {
+		u32 polled_cci;
+
+		if (!ucsi->ops->poll_cci(ucsi, &polled_cci))
+			ucsi_notify_common(ucsi, polled_cci);
+
+		if (test_bit(ack ? ACK_PENDING : COMMAND_PENDING, &ucsi->flags))
+			ret = -ETIMEDOUT;
+	}
 
 out_clear_bit:
 	if (ack)
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index c695b7e7420d..7dfebe17558b 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -63,7 +63,9 @@ struct dentry;
  * struct ucsi_operations - UCSI I/O operations
  * @read_version: Read implemented UCSI version
  * @read_cci: Read CCI register
- * @poll_cci: Read CCI register while polling with notifications disabled
+ * @poll_cci: Read CCI register, forcing a sync with the PPM. Used while
+ *	      polling with notifications disabled, and to check for a command
+ *	      completion whose notification was not delivered
  * @read_message_in: Read message data from UCSI
  * @write_message_out: Write message data to UCSI
  * @sync_control: Blocking control operation
-- 
2.53.0

