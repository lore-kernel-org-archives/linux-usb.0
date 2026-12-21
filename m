Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797873523;
	b=o/BD8Pg2twnhh2OBbY9oKKUV52X9pXnwdB0X6mu/P96JJ9KT46ZVHfygRmtWn+Wv2+9K
	 41eM+Cr8fugAKEbtMU1cR4zm7qBJzinCNTyY5ykCV/k35RKvy9oSXo/LAVGvpsf2rGMz5
	 15plHw18oW2rsruxCjLGgZb2/4o98qCGAXgnWVDEo48iE7+scIlGxW8y0Lc+m1iQDsdQG
	 JAOaqVfQ4WzwTxs/pDk6btnllQS2frQEyVK8ZF0fis5rguIaP1gETVbQ03z4sOWHdcJ01
	 6dJDieXrBj1khZGAlHLjp//ZBfY5trBLxlCZlL8pDAjNwSgOrBRSkkZY5HDcWghG2IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873523;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xyLJD+paXs5x3ck0T5YenQQIqplWDRHQWDNdf5gNglU=;
	b=0cIi69eo3sAx+SiABbDmxQOTShNHVV/Y6kUFkFpeCeo2n96vwM4RcxwG9RmurHX9q6Za
	 mcwwd+83VmVCgQpnD2g8J0hXIlNiRe7CZloU/XSRZg7Usw7JCJu4LSPwUapKcoua1AMHj
	 NAZU20f59qdHn1agzRixc8ng1X1Te1anS8eOpLWfcguTPWovd5KKJjmvgelBvQAatuKbs
	 gZ6dT6sGQEzG9L8T2OjH4tJAtZyAPSbmeYhTybs5lhxtfw/hf4GaKRKpyYRAwqWjGFXer
	 wJn+BgSilWfsgTwsDWg0Zse+FvYzrvGh5NHX2IB7wjsO461Ra/oUfWKt59VbdE6Tikw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jg+JEs1H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C106074F8A;
	Mon, 21 Dec 2026 17:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jg+JEs1H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797873522;
	b=o5sDinKe0/OVqZgnJzs9NUt2pz/q6KoqEyHm/r2PoTiizfbxRwXk53SQGqVz/LtxRaSr
	 vb/ws88ob3Dr0Hn3yf/rMogr75jiZYDGYY76hIQYn0PWPAXr9LGQG7fkL+g8rgMuxBqHg
	 5DQgEOc5++uD60MInQW6dU+TT7IboMQ2UYZs/cO/Pt5GPQ9X9C0DUOV4mPnNP3kg66THC
	 QU+5mYkrsAUqkZYGu43orDncltJwa+1TelS5tDvGVgKeUgCCQ5wSRUEiWvPFfKVI4Tjxy
	 DLeCxah2am0jeA3F+VaT1eRwghHrQ6lYSDfVMfNWvBGUSkFMjrMExWFn7EUY+5wX2kQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797873522;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xyLJD+paXs5x3ck0T5YenQQIqplWDRHQWDNdf5gNglU=;
	b=pV0zeMINvbILui043/06vfCVEn6wKXCOlKWMO5tlXjjXRoSPoEG8kpXrMm35YYv/jThK
	 Vn4VFSc/YGEAJG0P9hfBJueHtuO7x4AvVYBoVZu/Bq1Yy2io6gp9rMPGel/0A+vradRii
	 YyDQm6WCOxdsQLeEex6OrqRIpHo7PMcE3WbnSKDn9QqxRdR7+9MdzTJtXb8X7mkweI38T
	 6a5qXVs7UyzZ6f2a9ehDqnFUhr3LI0TOXDNX8swwjNAsSxsirIiU8FrJ09SBdGHcVlHnQ
	 NYaSV6GjWockUmV6/1UB4nr2TrIv4ehRkIWwtnJOe9fPTv8tmW8LPagXeyhDWtnIZkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E4841F00AE8;
	Mon, 21 Dec 2026 17:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873522;
	bh=xyLJD+paXs5x3ck0T5YenQQIqplWDRHQWDNdf5gNglU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Jg+JEs1Ho6c/T7iDrAwfzyuw0qSTgGcE3hBd8TPnUiIBiIaLVEHSjB03TUPXzyp8M
	 xEo3i2CSZ/xPRoO0DQNjyKAJlLW2+ArewMW3y9H/9D973M5srlkuGlBr5V1Uv4QUvm
	 IijvwQNYS1O97a7ETxJenSo6oQ9Gs2qLDWRffn7tNszJZtutsaSsdk+jR81JJYOJCH
	 jmpMu3euCFYy/ITUEzpAScs3nbuwWtSbvUNVnemdhz3o5LcsYlVFxAdJASuDb1aBO9
	 LGAT6lt1LDWOVykZJzd7JRTA+C4EoDdC8FDsDK7Qac57GdaIiLLekx4m7JQNyaG8Nj
	 6KjhbHqXMfwdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E90F563AB;
	Mon, 21 Dec 2026 17:18:41 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 21 Dec 2026 11:18:42 -0600
Subject: [PATCH net v2] r8152: Initialize the read buffer in
 generic_ocp_read()
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAHFfKWsC/22NwQ6CMBBEf4Xs2ZpuQVo9+R+Ggy0LrJLWtEA0h
 H8X8OpxJm/ezJAoMiW4ZDNEmjhx8GtQhwxcd/ctCa7XDEqqEhUW4mnHVvTKaC1QSVueylrmiLA
 OXpEafu+yG3gaoPqVabQPcsOm2bCO0xDiZ7+ccIf/2ScUKIw7W5NrbGSBV+579oHTkeoRqmVZv
 pkqBO2+AAAA
X-Change-ID: 20261214-kbug-l2877-120b656d0311
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org, 
 netdev@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797873521; l=2446;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=9VZ6Ubo2rT+oRZFM1/3YxsyMUkxg8V8kZ5SgyOXsTsU=;
 b=V+Xh1ZjXklCI1lHVP922xSILuwf6YQ7C+2XI71G7FK7hJNK0esHozOpj/EZDwn/h/i6UnV7YA
 irdR6VEf/knAdmmp+y0vAoP6U7Zp7zCyQ5wVf33pFqgw86skvXjTsKT
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

generic_ocp_read() returns without writing the caller's buffer when
the device is inaccessible, the arguments are invalid or kmalloc()
fails, and get_registers() copies uninitialized memory after a short
transfer. Callers such as ocp_read_word() and
rtl8152_get_ethtool_stats() ignore the result, so stack or heap
contents reach user space, for example via ethtool -S.

Zero the buffer before reading and allocate the bounce buffer with
kzalloc(). Zero is what kernels with INIT_STACK_ALL_ZERO see today.
The 0xff used for failed transfers since commit f53a7ad18959 ("r8152:
Set memory to all 0xFFs on failed reg reads") would make busy-bit
polls time out on an inaccessible device.

Found by a static analysis tool.

Fixes: ac718b69301c ("net/usb: new driver for RTL8152")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Changes in v2:
- Zero the buffer in generic_ocp_read() and use kzalloc() for the
  bounce buffer in get_registers(), instead of initializing only the
  ethtool stats buffer, so every caller is covered (Sashiko review)
- v1: https://lore.kernel.org/all/20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): drivers/net/usb/r8152.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/usb/r8152.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
index d3bb7ee9c9bf..c2892b33b482 100644
--- a/drivers/net/usb/r8152.c
+++ b/drivers/net/usb/r8152.c
@@ -1372,7 +1372,7 @@ int get_registers(struct r8152 *tp, u16 value, u16 index, u16 size, void *data)
 	int ret;
 	void *tmp;
 
-	tmp = kmalloc(size, GFP_KERNEL);
+	tmp = kzalloc(size, GFP_KERNEL);
 	if (!tmp)
 		return -ENOMEM;
 
@@ -1421,6 +1421,10 @@ static int generic_ocp_read(struct r8152 *tp, u16 index, u16 size,
 	u16 limit = 64;
 	int ret = 0;
 
+	/* Most callers ignore errors, so do not hand them stack contents */
+	if (data)
+		memset(data, 0, size);
+
 	if (test_bit(RTL8152_INACCESSIBLE, &tp->flags))
 		return -ENODEV;
 

---
base-commit: d473c03dba772d3e88a4f522dea2e954adaace0a
change-id: 20261214-kbug-l2877-120b656d0311

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


