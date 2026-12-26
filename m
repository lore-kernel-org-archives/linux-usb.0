Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248594;
	b=lHOK6iUrhJVifaKag3FM8PbTnG2gpsqSvIeSB/nnXNply0mKt1pD6FrZImB+qpTehzVS
	 uFA5Z2H6n3b1BX/vbeeHOpcX1VRLo8kGYsiw2Bi/FaoBOGIRdZwjovnhomz0ddMbDadtv
	 qcETnef7Ta18v3ux/RXtoFiQxa0rHxHhte5xX1Ccs1sGZtye5sxngMih8WouIljbJ98lC
	 SV4h9QDfxDQ7oAjeMXTlqIcin1wMQJhumJ0dwjSttkEILGv8MY0J+LhGukS2Ahh0C38YW
	 BC4WTWPgFEW5sg8INuROtXocqLufpDxkBrE0HCDRVCeFqBXmYBhz/n/VcipCec7i17g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DcvUaDpThkWLodiQdTeN5wnqDy2KBfG73W3ROFNM6OU=;
	b=uJR+pdYXizMbqswFy7SZDZKCFy3vep/l0cvx+idj1O9oE0FHWkbBxEsyMmOQtp0vjQOh
	 IAL1jW/XC/SJ03mHL19kk4F06whtmG1yfcVk3phtT+f8Oxi1AOud2kSD6WJSF59IGaUBc
	 3kEmvi8/LcRy6Ie95XitOx25FguLANyPB+4DfJyVQRT5r5FNLw0KNwJ8psM+DKXn0uPpL
	 K4LYjElnfGiHEVqImSDa4Bb/X4XFWls/XOgdt8VHBMtf+SyISwzD6m6tynn4m2S8FRo3c
	 7c+VPHpaIHbbCVD8A20jRXtm7CvvJ3Bq4jTIdi2lDgHHYx17SmdiFGBBmad/2TMMmEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiN38roy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA380606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 01:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiN38roy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67AB1F000DB;
	Sat, 26 Dec 2026 01:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798248594;
	bh=DcvUaDpThkWLodiQdTeN5wnqDy2KBfG73W3ROFNM6OU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NiN38roynkPZ0LZvBcPDfhI0vPYAdTV+ZBtUymhQA8tz3aZC4xCBmC+jYcDOUjpIC
	 M5jsXt6Gi99d1tcDs7sLu7x14w+Ntlmhr8XCtUvTk1YP5cXht5iTDx2r0ftQs+BhKv
	 8MaRpRVb2z9K7wYT7GVnUK5dEpAAcmhJkh3IOxdtlzN7xbtkuT1lUWh9Wq+ysocgxv
	 wC5FJ9MjILDA5ZWUcpJeR3TgTyvuIYpZm7La4jPVT2+e4khKv93bR8PXCWEITC2Nl2
	 DGz0JLcOsZokCqvG24ktVoZTrbjEYJ5rukEBbgVpKMRYvTz6AyJ1ol5tSE14X9hs/L
	 KzqByPcm9Zb8A==
Message-ID: <sashiko-outbox-288589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/4] usb: gadget: f_printer: fix the requests lost
 when the interface goes away
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798247453.2630-1-zeroxjacks@gmail.com>
References: <1798247453.2630-1-zeroxjacks@gmail.com>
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
Date: Sat, 26 Dec 2026 01:29:50 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("usb: gadget: f_printer: keep the io requests reachab..."): 5
  potential issues (5 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798247453.2630-1-z=
eroxjacks@gmail.com
