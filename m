Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653543;
	b=SCuGz0WStfglbNOStYwPdJF251TsZojMRvzCXH+/CtFEjOgJOdnV2hkpQjWzOIOyF91z
	 DBVoSOwXGmBUalqdhxDXOn6gk5xHPUuFv5Awi0huuJvownAF/Nj3IT7lf9k/bhvhIKPgU
	 Z1yO+2MXGEUyAIQYxtrFZFl2+OVrELkuOFgIykrGAeKEKvCxGYEQIzECNtOqKg9h+Bm48
	 gzOhpO+9IewckXYwAY/Vz795pk6ftje/gRWSd2ruRsdkS1GzME+l/YgfK+Yesm8fNNF8y
	 rG1BKC9FXqeuiNcYXocRLb2E9OSiuNLlJ+XUWNLhJdBCE/+s8FvPjqPt7rWfIkCtcgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653543;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=6cAlxBsdxnkJokq0Rs4SeMcWK1cd91xDQjc6lBSUyBY=;
	b=I+V+jtoboxiihQS4BQ9hodgXNVhQZJ5kTb9HfLqFohNQFlwV7f9htbh/NSUktuMftndP
	 9P/0Py2SsnfNVFypodcjDxzCvZADUeToXlsp8akOGRSgngwBliWmLHERIN3onnkjzwIfs
	 9HdlBriCW27GjswJPSmMR4sHBP4auwD3pbmpHKqOzxnJ0IwpcaKIRqS03VX65CwSI9iho
	 AGqil1SZ9qpY4kmikEdrNMq46GdPisQfvpBS8TuD2nnY0PrEyTTBOLUof4esr4CYZQLHs
	 gqFtp48Yr1GXKV/OmlSk2t4tEProfCuvphMTBhdbdxd3vf3vZvUsYXMmMjASh0XwsdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lAkOgobr;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lAkOgobr;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28793606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 14:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28793606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lAkOgobr;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lAkOgobr
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5D9E81F79D;
	Mon,  7 Dec 2026 14:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796653541; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=6cAlxBsdxnkJokq0Rs4SeMcWK1cd91xDQjc6lBSUyBY=;
	b=lAkOgobrX/k7sH7NDRuJf80QAsosZQO3L+J2GZB7uAQbP4KivSz4YXXF7dRH+4cRENrHiI
	xwdRC6EeQnavdXLOcOJzJKzdkpcvN9sPNUmMxjTfZ9odpcLKYMslHalhDU2TbvRCyFPaoM
	emPdebWGcBmD4vR90sRKhrWXRJodvUE=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796653541; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=6cAlxBsdxnkJokq0Rs4SeMcWK1cd91xDQjc6lBSUyBY=;
	b=lAkOgobrX/k7sH7NDRuJf80QAsosZQO3L+J2GZB7uAQbP4KivSz4YXXF7dRH+4cRENrHiI
	xwdRC6EeQnavdXLOcOJzJKzdkpcvN9sPNUmMxjTfZ9odpcLKYMslHalhDU2TbvRCyFPaoM
	emPdebWGcBmD4vR90sRKhrWXRJodvUE=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1B62B134C6;
	Mon,  7 Dec 2026 14:25:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id qwf8OOTBFmv2ZQAAD6G6ig
	(envelope-from <oneukum@suse.com>); Mon, 07 Dec 2026 14:25:41 +0000
From: Oliver Neukum <oneukum@suse.com>
To: mathias.nyman@intel.com,
	niklas.neronin@linux.intel.com,
	linux-usb@vger.kernel.org,
	gregKH@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>
Subject: [PATCH] usb: host: xhci: xhci_alloc_dev() needs to use GFP_NOIO
Date: Mon,  7 Dec 2026 15:25:36 +0100
Message-ID: <20261207142536.41341-1-oneukum@suse.com>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -11.80

The function is used in the SCSI error handling path. Hence
both memory allocations must use GFP_NOIO.

Fixes: ddba5cd0aeff ("xhci: Use command structures when queuing commands on the command ring")
Signed-off-by: Oliver Neukum <oneukum@suse.com>
---
 drivers/usb/host/xhci.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index fc1b0a6b0429..ffab2744b288 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -4233,7 +4233,11 @@ int xhci_alloc_dev(struct usb_hcd *hcd, struct usb_device *udev)
 	int ret, slot_id;
 	struct xhci_command *command;
 
-	command = xhci_alloc_command(xhci, true, GFP_KERNEL);
+	/* Use GFP_NOIO, since this function can be called from
+	 * xhci_discover_or_reset_device(), which may be called as part of
+	 * mass storage driver error handling.
+	 */
+	command = xhci_alloc_command(xhci, true, GFP_NOIO);
 	if (!command)
 		return 0;
 
-- 
2.56.1

