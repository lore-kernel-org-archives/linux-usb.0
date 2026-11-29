Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959932;
	b=3wwcaxN09Vze7Vl3oVtKTQjSxy0eFhVHW/luOwFnQF3F7HSvMTatMMn5oaGsXBP6dTRG
	 mdcABO3BhV7Gj2hDFL5ua2cxu94FXZvFqN0mvFLrSQvDa+Zdc/N9WVOU6b10GBESYO8wV
	 c/xYNTl6rUVGmGUfyOGXD4XizZrElFUkpGCOP8efyObAErBey4WRDS4heZ3zLGiKSZw+b
	 lBIJgo/ItU2+drUaxkp+A6PUAWM+5HrSNeHQ8n2icn0sNi41G2qDBxRGsuO024yxQ3LLw
	 fT6wPKYJeoVExf2EfhMT+w/OysvkpwKFbThv4KHhNvA24XtXF9+Cz20gkpWKC1KtTsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HiSKnZBSuv/z9TCFfyRARowPeAMY8JyrizHyjgGUdDU=;
	b=0rucWgrG54WfuF5KqhFS0KwcJaZE1g/iKmtALPNIju1PkJNu1ymYU9Wi7Cx9ph3IUK2E
	 gw0VvbC6iN760VHKA3avrc9bUVWzpIf2q+Z2XELMi8QiDWGg0w9dRpKPRqmzlVNNJwd03
	 Pqi9SHHWHdOSVDQTmITvUJ/dL2tcxRyMakRvYs5v9fj+lonsfA1TFdvJQbqHgtPHU6XCQ
	 v7E1m54kMejPD+7KGLNGkR2Awylvpw/5IHtF3DfAyvz8aCF68vSoMXREadny7uxoGN4sO
	 rF/y3ie2Fqs6BUpAEk2n6cffvNJEJDpeWIVMTR4b3zFFMap028GLm/ciWM8hB8J++pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KojjCVjX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08542606A31C
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 13:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KojjCVjX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841611F000C1;
	Sun, 29 Nov 2026 13:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795959931;
	bh=HiSKnZBSuv/z9TCFfyRARowPeAMY8JyrizHyjgGUdDU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KojjCVjXq46f2fNIIp4AS94vwjbCo7ZUH0uj/L5KUZ3uJ0M4QO1qWzbA6SIL+nhkG
	 yxqqRB58jhmAyTmrPRmKVaT6emI0h/V8a0w1032kIy7vSBuQKjI4Xnt2wmC19EMsP8
	 H0Kp+1AWORIMUN1cQXYqD87o3S87s06sbfQjUpsy85eSZD0MSWgoxG9OJubVNSAOf9
	 uoPX04ifkOfh9OoAotjyynyoBbfBsTlpZg94tXzV5Otkz5fqLdwHxbduAZImxvYQI7
	 p+5LM2yAINCKyPTa/URBjuLLuERheUfilv+NQAh+rn7BhIpSntT31CibI1ANYEHozH
	 QS0WDPOy8byWQ==
Message-ID: <sashiko-outbox-239642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] usb: gadget: f_ncm: drop datagrams larger than the
 NTB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaegyun Lee" <dreams200260@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261129133609.403044-1-dreams200260@gmail.com>
References: <20261129133609.403044-1-dreams200260@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 13:45:31 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("usb: gadget: f_ncm: drop datagrams larger than the NTB"): 1
  related pre-existing bug noted

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129133609.4030=
44-1-dreams200260@gmail.com
