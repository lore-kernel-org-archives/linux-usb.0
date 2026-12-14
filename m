Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258196;
	b=PMYio9a+kLQ3AZArZyg6EP8Dhdq+5GCZYEcxoB8T79ZtoUE8bEVmchl3F+FHmQNu4wNB
	 ADdkBfV23kV3MeKNcuQGyYQ0a9x+G6fXdf4Iyx5wC1CEhmRF7G1dr8zk1h3KM4ArK4ijg
	 v4Z5xVoFUuKZjHmuLJFdpbeOd0PIxpzo3Yi/h20eEIcQbkgI6N4IO+aUbo2Au8WwHwo2D
	 68d8bT/XOeq9ZNvLdkQkhNWRUC9Q59V6qLoHx/7jK8+jciCPNw3nAm0nrrY3v2vTAAFEE
	 qScHowo4Uw2S+l1GzBMqor3XQkMokjP8GCCUfBxW1T6GRQlW2hh5lvGbs9rlQYeJmXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BP8CSZrbYV/+PoHy3Lqa2hrxyn0IaO1Xn22uafcv1PM=;
	b=nScTRFDNDxfT1RWzXRBLPYuQmAkGIv8uxMW/g3dNuFFWUrt+yFQXl4+WeFJkOTj34W5V
	 NO5cdl4dwqd4sU0QVNG2VJ4bt3YpGLgcX5NJo6ydMCZ8byOCMfHTlBBbmOg8iA6INjEUI
	 Gd7OVqPfdxg7uomvRPgN/TwgikK7la51o1nElNSByER2kVULA7wtz6Co1M/HHkFhDWOoU
	 PdqeDmngK7dk5molBLU5+MMg7CBfeHoXuvNtHbZ3rblFH+t1qLfCjX2f5Y30MCX0L1gOL
	 wjKKWrzUbSc2rQUaBfRRV+nc59khZF1iVpq8cp1IkvfGBvg/L6qxVgw46BglO2H9MmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tuw7wbC8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF6B606A329
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tuw7wbC8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F501F01563;
	Mon, 14 Dec 2026 14:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258196;
	bh=BP8CSZrbYV/+PoHy3Lqa2hrxyn0IaO1Xn22uafcv1PM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tuw7wbC8uDRqOkHPugVboFyx1vpLCN5IYm2+IZg8VSNaCXuvlNHgj6TLfOr0mOVlM
	 jzI1Q/6Mv5mRh2X/6I4L+ZwNcveIfN4CPTfna+ln0n6BFHJ9rpsbRhqi1Kh6a0Emma
	 M3vrIPIqyQpo+VZ3S+L4ScXQF1e2Tfb3qOvt8/YIYam7RQ7+1RVwvI8vX327NGEgXM
	 /IxQKVpJRcM+GpqSPX/vRYcVs4juN1Jo4NMZVZ8JEakccAMcy7T/8ApJM4fBBymqsS
	 DJmWMCaXnZXL36duVdRkqr58vqON/YXwdlhSRQbiPYz4s+hEddt2K89M/7a3urHJ+b
	 ED2KLgPFABiJA==
Message-ID: <sashiko-outbox-268688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y 0/3] usb: usbip: ISO receive fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongjin Lee" <contact@marulee.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214141038.1276-1-contact@marulee.dev>
References: <20261214141038.1276-1-contact@marulee.dev>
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
Date: Mon, 14 Dec 2026 14:23:16 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("usb: usbip: fix integer overflow in usbip_recv_iso()"): 3
  potential issues (1 Critical, 2 High)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214141038.1276=
-1-contact@marulee.dev
