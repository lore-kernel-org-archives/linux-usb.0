Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178779;
	b=3gkQGTVwLdQB6LJcPxdMqagQKaeruyrgjr31b/uOLCmfkFZSODn/3gMMXjh1SIIjCm1A
	 f69e5exMYw7m1N8raTszNqpwOuz+HuexD5qHkg+VpkAw+pfQlHyERnZJUfhffBiYs1n9w
	 Nx17NTu5GgLP9gbi/78dU6HLCHKTCb+Ldnqk3032bz6kv4/yXF13B+SUWjYCWdjqN1HXi
	 mUDIBokJobpDIHc6yZovWxwOamGKx9t4Azngjggo2nLDNfu0vCm+5KqSSvCmdTdp1UNqq
	 3t/ADR/ikYzFhv2abJyq104BWZFbz6vt7fA6hXT8OIBMb5SK9t3OpUx1NsgmtJd+VVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8TeraeF0/Rrg6cMZiUxgwDPZd+tNIxYdF11oCBNvzKQ=;
	b=mZmyjmHrfHHtRknyobx5H+Zm5bkvmCVus7uxpxS0KpaU7qHmouNwphq0zuBYKIbNc/Tw
	 SOgdB+WXyh7pi6uJ6hHnLXYPCGYixRrFDXPb7c74beexEQRpgSkXtqVg9oVMsmZoTrkln
	 SBp85zDCottp+bLn1X95YsJPMyOVYVSOkpMvDTDHE9c6qdAZg4XXuHJ9WDkYqpLViC9to
	 mHSBYQ1uCmiTfoDxitREDDCzzm5CqEpezCenXTa52Oz7OYqFHaLK9VQ4+dg/Yr761VB4o
	 34wUT9Jlnf+wumTfTYBsQ8ANdc9nRzKZ3G/oJ/BbxYIpXd1a5LHeMxO0OZis6Sob2Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wp1MneYd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB45606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 16:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wp1MneYd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93F9D1F00936;
	Sun, 13 Dec 2026 16:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178779;
	bh=8TeraeF0/Rrg6cMZiUxgwDPZd+tNIxYdF11oCBNvzKQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wp1MneYdcsWDLGcMygVhxz8qMlkf/k36uX3cXHCduo3l6ZVGBQt9na1ppjg8a3/5x
	 UkHhZFNWYJV2Z9LpLmG0PepQouVocYea/lOzBeZBwPN3DQwXUzljOmrNTEmu2fNoKc
	 mmIfAD6AdiCvjh6uaH6BvMvMRPUuDZ64FekAiHTMu4YQa2jgHscuxLjof8HQf44gEl
	 c9ojNII5nAYntYUKyHUf8pqxfS/0nGCxgmLBMagTWiLSSYf7l6tq1I/ndAljEApB1q
	 761DLBsCKRPpQrCW3oLd0FADtxqm4rKf457uLNQFNj0vW65RNfKxosGvjtvgVegSsC
	 6J3Pw0BwWyqpQ==
Message-ID: <sashiko-outbox-266940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: typec: mux: ps883x: Fix firmware-configured
 probe and cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
References: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 16:19:39 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: typec: mux: ps883x: Fix unbalanced regulator di..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-ps883x_pro=
be_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz
