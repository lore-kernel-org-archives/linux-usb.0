Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168297;
	b=gcUe6CCpAlj92MFJkaapy5NVgDPxWQPnTduXPQ27ERA77C9GBrUDpDn/fIUyTfsHX3gb
	 J1+jT8qUDwhekzsWE7maWEtNcg8PIhJf2rY1v9CJ/7g7uMdKxwgPPiijkGdNfP12DNvhJ
	 a+dGyImXOjanztykWrJV6Db+meCu1vbDdVhhwswqo58Hl9qC01k/sntisI3Nk05wLk0Ya
	 aYvg6pViwR9RCC3ohbfc2hm+umSMOBkPkYUde1tkw0N1KHJ/SrU4tBl0xDXAEPM2fiGXj
	 /YLah9UpwMVT3pBh5Tv35YJscIorZ5iRCKs9Yr75KOBYmELmCUWo/EJhjscsLCVqrBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168297;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u8zN41PppzfHoRd0QkYt45Yedfo+XfKwwt5CVmIR2Og=;
	b=Sc3EHmCbJbET4LSpB+l4mzqPGk3ygbkS8g5fQoU+C7UgaNKB3rzCbzuxPrTWWAJI3bxe
	 uuYBzAH179JStxVCAMtxjUeo4PZQfjWrSMe1lDfU9AmPs+voOYnoSKKlYzjWsQD+Dfsoy
	 vYuVZ6bQKlPWqUCgaJirJ7xCDxPmqpH2eHOzwIhLJC6vFONlKoShv8quhpaOy2LFkQFJP
	 O0H6DfliUoNAbiSqK+vRcG1JrUOHgnowy1w4S3RQkXvJ/VnDAyn5mczn7AE+tzMz6v2u0
	 wtPclD7JTGr7jDBEOSdpgBEM8m++wYZQ1g4j1B7oa5Gwn4p9EzDRGbvSKDI5+Lcd3gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjsBpwPg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6AC606A329
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 13:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjsBpwPg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 662CF1F01563;
	Sun, 13 Dec 2026 13:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168297;
	bh=u8zN41PppzfHoRd0QkYt45Yedfo+XfKwwt5CVmIR2Og=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZjsBpwPgNk3J4kUDRH7sFbUuFULf0q9P1NEp09TC58fFpNM0JCW2PYUreYsdCAZhm
	 RFOsvHYILQznmV76yFNK2BewU1CLRDXWbGzq31yE5YvUYGc9BxSh4DGOMeHBus5x4I
	 RoiWpWRjdg4hpqpb0cRcW7d+RKka0XP5vbyCyU2smA1Clnk2c0ZBn6UXYf7dh1Vexw
	 Gw9wgA2hzvx5F+afB2J1supywF3BceS5bwQb/54+q1u9mj86fx26OExpCn6BzQx756
	 g7/uPC2o6wLgxbuAIcretsMAGwcHg4QNffzdPFI7IzRrSd5LMTEZTVSkYctn026UUx
	 yoKYrK/2mlQpg==
Message-ID: <sashiko-outbox-266809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] thunderbolt: Wait for DPRX before creating the next
 DP tunnel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
References: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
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
Date: Sun, 13 Dec 2026 13:24:57 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("thunderbolt: Add KUnit test for failing path allocation"): 1
  potential issue (1 Low)
- Patch 3 ("thunderbolt: Defer DP tunnel creation while DPRX is..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183555.3905=
904-1-Basavaraj.Natikar@amd.com
