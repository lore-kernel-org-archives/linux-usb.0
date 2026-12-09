Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788223;
	b=x+GTG778pbuhPZd8blkQ8Qdn+xqWza+ds8QXlzOSagBsiVkSzrS6AwkglreYiUcxYxAM
	 NbeQw5LVYCUWutaHi1gW2ZOKXt409339R6QRdEaEpW+5gXEkHc/WwhJJ1d0xb6ogt2j//
	 KxTUIqotfS5O989hYBo6zaMPS8QTr+l1FSSB4lpX/VOzP0NDGrDHBXCrLuDDtDpR6lay0
	 EVFdkoGEhDrhFlpAbakHHkLoK5cm4FfkNfpup2rbg+1x/crc8yNl95WTqu7ijbsB5zgzk
	 n0T747mVfDTewWHTvAfY38YJCt1hMYO/83rJnkVJtvECtl/L5vfTa3ghi6pbXZ5nZxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WiNRLhT1K6fkRojgpRKzxCZDL23VMNUJUf87r6SMRq4=;
	b=0S09mg2K0zuokxJcp7XEzXym3VY9ht0L1mZUA0igdiBo45+Hx7z/OjIztemz5NCyUEl3
	 I/+AtXz3vpBt26U/hA2eJObSGMJBQ6qVJvwFoVg6CyEanQc6sMuvhOhTtpH00mHPRbkpx
	 IJvMOZCjHHzRiQkNjwv1cOYkxaWFOtfA1/V1RCg/MXrGsyG3Q/m8gJbT5Aw8ZUHfrmR8F
	 VIugcdIRG5F0DT16DNB8rZX7dNV2d1Uhm5xegg/+BcAlQYOVjXvhRIv6rGcC4T8Suq1o/
	 nGBCqUnfwE0lzVBdQBKCo0Z0LsIkQU0cJM08wcxxMH72lLumSS+XT3yw436qCCOBCpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6ZiAvBM;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB77606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 03:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB77606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6ZiAvBM
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e2e3488d2cso173712b3a.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 19:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788222; x=1797393022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WiNRLhT1K6fkRojgpRKzxCZDL23VMNUJUf87r6SMRq4=;
        b=d6ZiAvBMG8uAstKMXfpFKRTdNLItu2rvMkCdpPajoVIkN53zx++zcdJSkeWZ7faeoi
         0ZahoNJKaAxqDas7ot3rZyS64AKs1tPiy+hIBg6Yqu1fWypLcChKPETWfUgjFpG1qw0B
         PDgXO7UmbrjgKI/uYd0XdW1i6GbsGoJMDFLh4Z4mNDjfUMXexqm6cSe/Jdkt5m5YKUan
         AQZe+PHq3cqxtSyHMxI1EeExzaXYrHgvqdkYHLdxZbSZzcGqd9AcebSb7oYjU06IyZ72
         mqOWgaVJ802O6TQbOA3m07xsYyfkmdG0s5JaTjzgxtXPGL2WlexoQ2jyUtdO0Z1HuB5i
         /A4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788222; x=1797393022;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WiNRLhT1K6fkRojgpRKzxCZDL23VMNUJUf87r6SMRq4=;
        b=IEtDKQB+X/9oIlGIsE7sJkwF5Fuka8iMfFTN5pQvlqgz0R8w1ZBLjOIK/NvEzsRlyh
         9YYPIsyNwYD91WVnWXkwNWeP8DKCSJWTaNQ5uac5c/5LRIGFwdLR1vf/jd9TrTEpdTc6
         Hi9N/YtTlqmqhNSVZzKpmPo1j1mYAW+tihvJa1WrmqFo45B2JQa3YjR6xuuWm/CRz9ML
         yVkxpAMvfx9WKDtjsr2NOpFW4cVOqgLgrc2Pau83rgEjAwY9uTtcPuFdbjernALz8YQO
         nEImaH9BcYkO+4OKl3ShSFStD0W3ohjF7KSVUWMc7CPwaI+Ie7ZQZcZ1uYB85WmqBXHY
         QKlQ==
X-Forwarded-Encrypted: i=1; AL+hErGxWYc7UNUsD4zE6qTG9Xp+c7mWDecSCCoLRWLmewjmpTo0/VoT8AZ8pIgbhl2SZkEXvE5nxyIQCWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3u+nUep7YDovnsqUpIEVu/n39i9JRBbi1PeB44vDqlpoODY/O
	vsHr7W7yN1dpxIFYUGY/nnbJr8AmdtflUna9Ts9sucAseMOVHyJizKz1
X-Gm-Gg: AZFdTZeY2BYAAvDdHJSiA2b9ZKndRWYNxufYLPXI3/+9J+suZlFZtGLp+qpsaNEV0yV
	TCieJSvr02ZP/87krrnk33Dj2AhfSsuuoz3mWgQKJMKQWGi4jWs+LNZvQ15lF9fA7SnqDLFlp56
	kfPCdQoe2b9zhvJfRv4VNTQtNzZgeIjysZbof9JmLC7WHdGMiS1obBbelDrT+D92c8RExLS9nM3
	W0Sd4fycMWlIQqPyzg6CLNK3gxNXoJRULlcqw81gLj3xk0wzafHrKptpZUgUcTkidFvg+Jv8Ssf
	p+RQZiE1nWcO5RSzqpHQKWLksTZAwst+u4CldFQ9TeZqck4FTAhpN+pvvmukVEor5l+jbjmwfLf
	BRZ5LkN9tbCpkF86bGKIubFygmp0chSbHypMaf4MaKr40VH2YLBq6uYJn3Gx34OnsvGEKiCRbNR
	tHeai8FZmNHnE5SMqe3ff1GJuF8PxiYpK9HH1S1R2wGWILj1M62givbnEeduY2O2yDbA2L7pavr
	Nis+W+l0NcbBezwu3+3b+PPMW1cxyntS+9Juc1e81UHSy6zsDzjcf5m4dyPVyi7k6S1uk4JyTnX
	jHOfqSmtNSlBz/YLF+rYJM/Slm2GqQBeS1u5MFqEkYM0aFfOi6ZpK9LPLA==
X-Received: by 2002:a17:90b:2f0f:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b86f359c4dmr1867339a91.38.1796788222376;
        Tue, 08 Dec 2026 19:50:22 -0800 (PST)
Received: from localhost (211-75-139-220.hinet-ip.hinet.net. [211.75.139.220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b594c4sm52990a91.8.2026.12.08.19.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:50:21 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH v4] usb: typec: ucsi: recover from silent PPM completion in sync_control
Date: Wed,  9 Dec 2026 11:50:17 +0800
Message-ID: <20261209035017.382050-1-acelan@gmail.com>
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
ACK_COMPLETE for ACK_CC_CI) in CCI but never fires the ACPI notify that
would wake ucsi_sync_control_common().  The driver then times out after
5 seconds and returns -ETIMEDOUT, even though the EC finished the command
successfully.

Fix this by polling CCI once via poll_cci() on timeout.  If the relevant
completion bit is already set, the EC finished silently; fall through to
out_clear_bit so the normal read_cci()/read_message_in() path retrieves
the data and ucsi_run_command() issues ACK_CC_CI as usual.  Only return
-ETIMEDOUT when the EC has genuinely not completed the command.

Guard the poll_cci() call with a NULL check: if a backend does not
provide the op, skip the poll and keep reporting -ETIMEDOUT rather than
dereferencing a NULL function pointer.

Fixes: 584e8df58942 ("usb: typec: ucsi: extract common code for command handling")
Cc: <stable@vger.kernel.org> # 6.14+
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

---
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
 drivers/usb/typec/ucsi/ucsi.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 78c3d8105522..cf5d3d2fd17a 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -92,8 +92,28 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 command, u32 *cci,
 		goto out_clear_bit;
 
 	if (!wait_for_completion_timeout(&ucsi->complete,
-					 msecs_to_jiffies(UCSI_TIMEOUT_MS)))
-		ret = -ETIMEDOUT;
+					 msecs_to_jiffies(UCSI_TIMEOUT_MS))) {
+		u32 polled_cci = 0;
+
+		/*
+		 * Notification from EC did not arrive.  Poll once to check
+		 * whether the PPM actually finished without firing a notify.
+		 * If poll_cci() is missing or fails, polled_cci stays 0 and we
+		 * correctly report -ETIMEDOUT below.
+		 */
+		if (ucsi->ops->poll_cci)
+			ucsi->ops->poll_cci(ucsi, &polled_cci);
+
+		/*
+		 * If the relevant completion bit is not set, the EC has not
+		 * completed the command; report the timeout.  Otherwise fall
+		 * through to out_clear_bit, which reads CCI+data normally,
+		 * and ucsi_run_command() will issue ACK_CC_CI as usual.
+		 */
+		if (!((ack && (polled_cci & UCSI_CCI_ACK_COMPLETE)) ||
+		      (!ack && (polled_cci & UCSI_CCI_COMMAND_COMPLETE))))
+			ret = -ETIMEDOUT;
+	}
 
 out_clear_bit:
 	if (ack)
-- 
2.53.0

