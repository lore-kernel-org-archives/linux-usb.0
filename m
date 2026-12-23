Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996799;
	b=QE7xg5N7dg3ttsir32C+J9PPi2McsolVoYd4s9++KqnkGPaVGlS8fKRdoJpWll1QGvvs
	 9wr2vJftXzBDs+Azir/5Ztxu83rP6v1JtKe3bGqpGDqpl2bxNK2t1khIdoArUDREDVQ16
	 O0wIkAqrEBs05hh4deKd8IUgQ21CmvQbBNLouXGdGkVAPhqd9wuDbxAQN4/SH+xVWe/Mn
	 RjR9KcUD9Wx4QNa/9pUSeAqjQWQe3epefICMtwF1eEZOKh8G5O1TWkC/OsLLXpf8aSHuF
	 9ieYFsTODDGL2NgsBfOvo+u9f69Wqr3F2fB+LEuL9Pp08EsspdHribM7g+WM9AYk//g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=1xOpGyeU8Q19O1QfU0zemS21msS3/24ncJ9w+KnuJDQ=;
	b=NYUCpG19vpiqPUbjBVxp6y9sywNbpLZVpXSqCQQlPBAemduwF07pY4cRA4w2+IBl35mr
	 bDFBPFVZFhBb7Q+bXxHJmIMXMvIfXI92CbTvH3eJDtY8fsnbyy6IGZYObIjJcR0DJm+hP
	 Kaqe82WfEjuEI7FLsVWkiPXBBfIjKONizdSiYexPvobiXlxdrwwAI0gWlugcsqC2asWup
	 WKk0T9ytXKgwM27FdMlkjV09+yN/HZuN/ORSqGHuPQkTA30EDBFPiPQGAawS/NwP6/puy
	 70FbijRsMHWfpH8hkbWOkW3r77ZacpuchyrdI7Nw1pZ64RnD/o3zR552CnivLv1ktnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dRcUo6VH;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0126D606A68C
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0126D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dRcUo6VH
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ab4f652f9bso975520b6e.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 19:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797996798; x=1798601598; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1xOpGyeU8Q19O1QfU0zemS21msS3/24ncJ9w+KnuJDQ=;
        b=dRcUo6VHBxPwv3iHhYs+o4nepsKdnfCrPJFLoQoKS3dfPzHJkkMaT9m58dizDfHF3A
         46kQC6Xv4n7/Rdv/3SrsmsWfJD/Qkp9aQRt61Mu0HQZ7sY3BS3lJB6u2xtK2OA0QCuYj
         NSew0CynMtBfkJoPKL1Tprl917MCu69bphy0BUN/kIRzKLOhLvggL+1u/RxlfWxUwUt8
         a4ninkqOnjNy1lEljWSU7c+ZApC2MAF1KBy5t5cPGmtkMsXdiSJWHE8FDOREBculbpG2
         lGqkIUouSv3zOQ+1hC7RXuteYQPwZHrUvQYfxI5LlpecWn2Ik/xvf8SEESem/wVsitxc
         JzyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996798; x=1798601598;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xOpGyeU8Q19O1QfU0zemS21msS3/24ncJ9w+KnuJDQ=;
        b=ugAqn5R9RZkIpiZawiw7LP7ZXth7NftjzX4uIS2nuoW0QmdB6Lq/VpljxykT17ugXH
         n6IyJvX9ak6Ccp9KS/6Uq9LMAu4HH6b8ThTfTiykiPpOdGz2jl6t8OdPntkJIUcCm3Nn
         QFNYncPu8MBJknOU1tN88vrACqeh8KnXnV1Cgj2SYsKuaQoxgkv05RnIDo7F4m/BlYb7
         YqXW+OZ+vbWAMRx2uODocND3wVtc9Ccn/NhQPXHNu0dyYuTyfZCSHZXhTGMbMExaaMsC
         0Re6v1XaL/M/6JJECUyr4gDutZAkfrpJNBxuMWtaxGL6JP1Fu5JR2k+0lrc6yQfLiwFt
         025w==
X-Gm-Message-State: AB4q+uHQkE1uIy7tsmAwO3rvThjScL58+0Yho1dIaW7sfnsf+gqwgOax
	0L7WHE2DD+BWeAxgAgmETU7P2rsnfLMNOsKIQBa3HI3DqoTWLBE5bbvlDg87PlWrBVKJDz1sYAF
	Kxo8m59+i7b3m7YKfy2ZGUnEUiQAcXfVKwjubPSj/u7GGv41U7TVr2yQLbKq7Jh1Nl1oMr086kI
	7GkjeGWoMOpdExpXk6Doe2cHWbM8iCov4xtBGlZkHyMDqavPQAHx7MyRm6eLOlwqoj9t4QxFtZ
X-Received: from iot23.prod.google.com ([2002:a05:6602:c017:b0:9ee:2d73:b01f])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c194:b0:539:596f:6623 with SMTP id 5614622812f47-5899ebc5eedmr3625605b6e.64.1797996797736;
 Tue, 22 Dec 2026 19:33:17 -0800 (PST)
Date: Wed, 23 Dec 2026 03:33:16 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223033316.4106703-1-zhenwenliang@google.com>
Subject: [PATCH] usb: gadget: f_fs: fix NULL deref on bind without full-speed descriptors
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Neill Kapron <nkapron@google.com>
Content-Type: text/plain; charset="UTF-8"

The FunctionFS descriptor format allows a function with high-speed and
SuperSpeed descriptors but no full-speed ones. At bind time the
high-speed pass allocates the endpoints, and the SuperSpeed pass then
copies the endpoint address from ffs_ep->descs[0], the missing
full-speed descriptor, so __ffs_func_bind_do_descs() dereferences NULL.

Take the address from the first descriptor that exists, as
__ffs_func_bind_do_nums() already does.

Reproduced on next-20261210 with dummy_hcd: binding a configfs gadget
whose FunctionFS function has one bulk endpoint described for high and
super speed only oopses (3 of 3 runs); with this patch the gadget binds
and enumerates at high speed (2 of 2).

This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

Fixes: 8d4e897bd015 ("usb: gadget: f_fs: Add support for SuperSpeed Mode")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/usb/gadget/function/f_fs.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index d9f16844f008..7b1d1d16bc8a 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -3453,9 +3453,13 @@ static int __ffs_func_bind_do_descs(enum ffs_entity_type type, u8 *valuep,
 
 	ffs_dump_mem(": Original  ep desc", ds, ds->bLength);
 	if (ffs_ep->ep) {
-		ds->bEndpointAddress = ffs_ep->descs[0]->bEndpointAddress;
+		/* The endpoint was allocated for the first speed provided. */
+		struct usb_endpoint_descriptor *first =
+			ffs_ep->descs[ffs_ep->descs[0] ? 0 : 1];
+
+		ds->bEndpointAddress = first->bEndpointAddress;
 		if (!ds->wMaxPacketSize)
-			ds->wMaxPacketSize = ffs_ep->descs[0]->wMaxPacketSize;
+			ds->wMaxPacketSize = first->wMaxPacketSize;
 	} else {
 		struct usb_request *req;
 		struct usb_ep *ep;
-- 
2.98.0.rc2.307.g244b56dba8-goog

