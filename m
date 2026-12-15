Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797305416;
	b=n8yP6bMSPAOb5sRolrjPHpqyHG/1Vi6kDpjnc/3CWDGzJhE7xnBNKUH2kmiR6BxCsZMF
	 A2+yL31teIyCSuj5xM4hybw6Jq1B1D6jzsfgcmQKewla5yw1q3PLZNq+iPWb29f93fae7
	 JnH4uUzIwdyRja+OK0KzEX+qUoGDqILHtj+wLQ/3s9SLV7+r4l+dXkmSk6Hu/mLwH/nSv
	 +R/5tEdkt4mnsYzrg5IjJNViePyMNv3nQYNYd/2hGUKfH8K50OJV8lnGtGVUTj6cyxMFj
	 ls3iJ2ojA+B7BPuTlGbjCiN1XItZNkaKHLNiTMtbGN0QeN1fEARZPg3OnVUrnIZlD5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305416;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=54soNahOk4e1ngdG6nJD4gUcTZYjLopn026Jggs5Uqw=;
	b=RujGIq28288rHoYECGfNWSswGN9tA6wLEoIhy8Z7byCKpXLKsPUWJaxReiURup/LHay7
	 1Q5WLn6c5nmLpXLHuWzyfBUmFf3j/QnIlLAQvGH7RHfzDIhbMD32GoFdkMYZ188fRS/U9
	 l43OQdjGIESnLhy0w44wE7nhvTvg4JU0LoxiPkHdMlmdADBIlKTyhZfzys9zTvqsbcefd
	 nHJzwJKX2zcci0HiA4issD+127vdroSMCcRer7WXFagfnwLfVoGuQS4ZKO885VOYeH+WF
	 QBrXRAn3HO6UcKs2PoDHxqw8zW1UuSpbiTU093ebYVr3gBU7L41fE3m1pmJdiONLLag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NE2T0ckp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBFC606A31D;
	Tue, 15 Dec 2026 03:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NE2T0ckp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797305416;
	b=kDK1DOnNK5YPfFHucBsqtqwNjgTb0fyUebClSg7xlgYlgbAKaaWE/Dym7zpX/xnhgvpC
	 W/F+LpN/o4OXzjaTRxO9hNmUzU3AKrfxFrsU7N2Dxk8hwUCq4M0eoBHRKhOiBHq2+xgqR
	 A0jOmfa/lmKvAnnU2Wg739buVbvJqkFbryV5vdfIqQp6lh6VyPSszWeV22fDPeAMbsO0O
	 SLWP+pCNJupB+XrFOKraBKGptikAAcAsPwoRoce6sZJcitGWZyrB8Hll10nn2nr719ur1
	 HMMPpDU8IdigCEpAqEl9nYiCto+k1RoogQLZaiwi06156P/4dU58K3YUJbSbvSxV63w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797305416;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=54soNahOk4e1ngdG6nJD4gUcTZYjLopn026Jggs5Uqw=;
	b=k/NF2QnZIBvZXw9leErB7sfiobkbJyjUCg5I3vLnsB/uZlCyiuuYmpiSfxH7SQ/WzdtC
	 XOKI8RxvjzpxnuQNdRvET8B4CrvcHW2JYVYS3VfSX/DGP3ssikH/gKx7xGTOSvrSpbATb
	 t1dxv9Blb0fWnwMlH0s+mPXcD9zRzejyWOg9LyzvQ4cQ5OWXh/QcDNncYXyJLaGfR5Rp7
	 WmoyuDYxLwij64RIAggFEam6C0UXlMEayOJTKJt+QpS4mytPiLCZLubo3AaTV+61l2dJB
	 b44ansZZWd9YZEpffdgY5RH/tN7inDo5zHnJ/JnfIEAwYqD+rvxx1TzF7QWq5K7rGTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C50FA1F00936;
	Tue, 15 Dec 2026 03:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305416;
	bh=54soNahOk4e1ngdG6nJD4gUcTZYjLopn026Jggs5Uqw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NE2T0ckp0PXARLla+am+1A7GqkRLAU5mctKlenye+s1/C1AxBNtOftHg7cmCgDUhb
	 +CQiXnCKcTA4fw+oDMu0gyTxo3/Vyv2wPVR8QCVZrZrNGc5DgIDBhbzpi8Tj4dda75
	 pNqdUeI77163IFV/Jv73Cb0/ZxSwQAIjykg2oD7skPHTUCtNniCfkk2IUlShTk7HcM
	 QRnBGuLrbfdb4Wqw8kwcMNt+CqSy5S6gWd9gKm/PgchnOub+5qljZdXtWE/DC9iFk7
	 5c/WxH4/5xTdgF4zooMO0g0clS//cXvPcYcwvKLqI3wQqrwXBZebHlTC7VEYufvV2I
	 81h96LPzWcC+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B5A653F4F;
	Tue, 15 Dec 2026 03:30:15 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 14 Dec 2026 21:30:12 -0600
Subject: [PATCH net] r8152: Initialize the tally counters in
 rtl8152_get_ethtool_stats()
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
Message-Id: <20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAES0IGsC/yWMwQ6CMBAFf4W8M026qxbDrxAOFFZcNYW0YEwI/
 27R40wysyFJVEmoiw1R3pp0ChmoLNDfuzCK0SEz2LIjprN5+nU0L75WlSG23l3cYE9EyMEc5aa
 f36xBkAXtX6bVP6Rfjg32/QukDKLXcwAAAA==
X-Change-ID: 20261214-kbug-l2877-120b656d0311
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org, 
 netdev@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797305415; l=1527;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=TDmNEZaBqlO72t5K85ncEL4bmPjzlwtPo3ckNcwy1PU=;
 b=2HHP12oGC/CkGli4lg4wI4YWzELpMbXADkiMDbtQSAlm0cl3heP8IOKBlHhuaNaihESeNG/cL
 6Yy1Z2GwzpmAXaXC5bpSf10dgf/cc9QSYBuPpCZwnvr3+TG/9dGiSF7
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

rtl8152_get_ethtool_stats() ignores the return value of
generic_ocp_read(), which returns -ENODEV without writing the buffer
when the device is inaccessible or unplugged. The uninitialized on-stack
tally is then copied into the statistics returned to user space, leaking
64 bytes of kernel stack. Zero-initialize the structure.

Found by a static analysis tool.

Fixes: 4f1d4d54f99e ("r8152: support dumping the hw counters")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): drivers/net/usb/r8152.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/usb/r8152.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
index d3bb7ee9c9bf..d514509541a3 100644
--- a/drivers/net/usb/r8152.c
+++ b/drivers/net/usb/r8152.c
@@ -9075,7 +9075,7 @@ static void rtl8152_get_ethtool_stats(struct net_device *dev,
 				      struct ethtool_stats *stats, u64 *data)
 {
 	struct r8152 *tp = netdev_priv(dev);
-	struct tally_counter tally;
+	struct tally_counter tally = {};
 
 	if (usb_autopm_get_interface(tp->intf) < 0)
 		return;

---
base-commit: d473c03dba772d3e88a4f522dea2e954adaace0a
change-id: 20261214-kbug-l2877-120b656d0311

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


