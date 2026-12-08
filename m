Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796731795;
	b=QUHJ6uusCAwXkmiOLpegozpfsPQXKv1XcmVC5fXOu8N+s7D/gTY1S2RrDw89oqVWcQfB
	 1oC0ocARaaYdduToHRNz3mY7X8gvib1uqLpW3s/E3qckKLIgC0XzR9tTAXK/WH+42Ljdi
	 JZG06pN/+rcpeR4VliKg3DxRNHGFb+Dnkhk7u9t0pw1eYenC3vshePW+HQJJ3675ZpdL7
	 m6nhPmRQ45iB4COBWWPe47XoYGX8EpFgYrIf6csO6J48zlfiSf5VkL41JYyHPh2mO/SHH
	 mtvzdTqVrtHM6p1x5WXDvXrDR36HZ96b3qWR7FhB+nPbpYmOP9aTjcEy5hZu5kBA/0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731795;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RHQ5fBMMt7bsXABXPRayFXyDTubEA6a0LdUoTkFExMw=;
	b=zngKZvHdral16TmHYKzRQ9SWuIgqGsZEQ3DsqDxwo7Qb4etcLBw89U5jqf844O6v4O4C
	 7AS1nK0d86l5itD/PPxbUB1YtnNEWbBIPLHa4m0rjTE/wbt6+u6NAhP5E4e2ntgwIklP4
	 mAik4LYYGsJgYQA/r9JrnU4/Za1jyMImoJHlkyzaIyiUId8eJ5MCRvIl+Iyurd7zUWQ3J
	 rIaFmC7P+q6Qudfg7hbzBy2LiQBfS17/jd0aFsAbuQAEO+TDRKpzWscgbXf9kZVOGvfrg
	 PsNy9VG/QfccgtIJWRD4TdKOaFVo3wsEGn1WljGll8DO75W5H/+ZLgIcnRn9S5/SzCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F4306Nx/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC97C606A32F;
	Tue,  8 Dec 2026 12:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4306Nx/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796731795;
	b=GzvbfT/GcM+uTp30Njd6lSPrbWkVOfCd5QwdSPzgVBxHpXvU0hev0HviOgVcG6mESfdM
	 haxm/hWHhHSlyDhYUgLICXes+PmcNa/oujiLGaEvrXBh7UJC6j6bWmgC9ATA1+VVRvQi0
	 lD1pPKs+vdMOUyrIElbf9ktFPUL39Fs2K8KgG+Av/CdLSo1zxWlLAZ1PSk+bRpfTpr/Rl
	 WDaCD3O1xga2ag3M7pjEgu+rO68eEPLluulAuGx6jjSFRnIpfm9Z4n22L5iuASDT2J+sV
	 zVbKLTK07r/vn5Rg0YHjDz8hGF8V/KZLggo7o1n2SEqG2mQ7nDrzAile6hM1b270XhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RHQ5fBMMt7bsXABXPRayFXyDTubEA6a0LdUoTkFExMw=;
	b=o5hPXyy3iNVRrSoPuEOGJpZ4sZknp88D9blQ32b5cJ/yaIKfPK4MpOkLIEe71GZXjHwv
	 cLbyP5bTpFRBcmzkwxMtn1WC6UtCNIb1XKq5Wk7uU+wOXbjL3uVHL+CZO/JAG3IwwWwcv
	 zJIFR+7NWIEJXvlOToFiLcEPNRiC3D2EhdXSltcQ71xxFXyHe7MzcH3Lk95vsK6w5OxAR
	 X6KDbjZwpxWVeN9aOLqpp4azBSf40oQt1H5bj5GrabxtO7yudYcF1jJj2uORy2IpvD1nd
	 Yhuq155oLkEE1djU6N00ykScriR9M1dj5XTOpEMgwXPbcgSYhlUJCo6zNhu7p/ASMxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06AA51F0092B;
	Tue,  8 Dec 2026 12:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731795;
	bh=RHQ5fBMMt7bsXABXPRayFXyDTubEA6a0LdUoTkFExMw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=F4306Nx/nCvm9ycw4sd+7KYHmiN95mXg95nYdcWS2+/gOF6c2iaWBb6ilrCffLwH8
	 dE8VgqbuoBd0mXztk/j2f7bnUzpBJMg5Zs9oFoBjtTUoE9MEURGoHfLm1RZpDuXK2r
	 tz1+mggqzituCiCwyHa303I4iPqCpLJZhue0jc2L5Giz9wufRe2HN1CjhyhbvT3PQA
	 iTa2X1M7yqo4rbBu0ewTeIqtR6Idzkzyl8DkkSIcm/CnSoKdydvsI/zf71V7aHPN5C
	 uQPMpAheXApWyt6eloqsUNigToejfWOUTPNm6JnAjPJceqJEE4uTLPQspGm31pAfNF
	 F4zL0JJlWuvDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87A28512F2;
	Tue,  8 Dec 2026 12:09:54 +0000 (UTC)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1_via_B4_Relay?= <devnull+sariorkunemin.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:09:54 +0300
Subject: [PATCH] usb: dwc2: don't drain one word too many from the RX FIFO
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
Message-Id: <20261208-dwc2-rx-drain-v1-1-8ad7a9051cd6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0auQWTsJUCLGqxgXFAYdF2gGtU0Id
 y/W5Vv836CSMFU4qwZCX678LAPmoCDeQ7kRchoGq+3RWH3CtESLsmKSwAVJO+ezn0KaPIzmJZR
 53X+X69/1Mz8ovn8T6H0DoLnqmnEAAAA=
X-Change-ID: 20261208-dwc2-rx-drain-e0447f73ad37
To: Minas Harutyunyan <hminas@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Haofeng Li <lihaofeng@kylinos.cn>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796731794; l=1851;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=klevGYjEkzU8ZjFqsLgqQEUtQC806xf5pyec8dL38UQ=;
 b=O0Q2/pQNSapx77fN3qyvKhUMC9vRc9eb75JznIb7DWEIoQiYnGhVF7blfs/UHNXOD9hlwblGT
 6qLuLFI1hknBofDKI6bjpE+NJ2PuWrOTrXVo/DGS3FC6I3OC1L/wJy/
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Endpoint-Received: by B4 Relay for sariorkunemin@gmail.com/20261103 with
 auth_id=1408
X-Original-From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Reply-To: sariorkunemin@gmail.com
Content-Transfer-Encoding: 8bit

From: Orkun Emin Sarı <sariorkunemin@gmail.com>

When an OUT packet is larger than the space left in the request,
dwc2_hsotg_rx_data() reads DIV_ROUND_UP(max_req, 4) words into the
request and then drains DIV_ROUND_UP(size - max_req, 4) more words.
If max_req is not a multiple of 4, the word holding the last bytes of
the request also holds the first dropped bytes, so the total is one
word more than the packet holds. For example, a 64-byte packet with one
byte of request space left reads 1 + 16 = 17 words from a 16-word
packet. The extra read takes a word from the next packet, and later
packets on that endpoint stay out of step with their GRXSTS entries.

Drain only the words of the packet that have not been read yet.

Found with AI-assisted code review (Claude Code).

Fixes: 44969e9a46ff ("usb: dwc2: truncate PIO RX FIFO reads to the request's remaining space")
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
No reproducer was run and the fix is not runtime-tested. Build-tested
with LLVM=1 W=1 and USB_DWC2=m, USB_DWC2_PERIPHERAL=y.
---
 drivers/usb/dwc2/gadget.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 6c8a9f05ff..cb3bc920a8 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2334,7 +2334,7 @@ static void dwc2_hsotg_rx_data(struct dwc2_hsotg *hsotg, int ep_idx, int size)
 		 */
 		dev_dbg(hsotg->dev, "%s: packet %d > request space %d, dropping %d\n",
 			__func__, to_read, max_req, to_read - max_req);
-		drain = DIV_ROUND_UP(to_read - max_req, 4);
+		drain = DIV_ROUND_UP(to_read, 4) - DIV_ROUND_UP(max_req, 4);
 		to_read = max_req;
 	}
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261208-dwc2-rx-drain-e0447f73ad37

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>


