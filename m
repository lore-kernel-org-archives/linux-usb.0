Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467130;
	b=KLGoMpGmbZnbe5q/vOwSQORLDKqfSgdGZFXqJQ6JD0LIMDX7lODq0eFRPqK/Jp7nc6Oc
	 0Hco2nA3SG5YMeigAuXLMtX3PQHqBAr/UsRF0AmJaqo14F0UrKGXE1dm+vPkfgErB3Ihm
	 NJHdDrd3kTjF+JWMGoO5O2G0U6keOdCqLK+JdZo5o6Jy8hfcQX6n0IebCqyhKxvDJuHBo
	 xx9XZf7dZJ0xIrVECOcd/HGvg/LeS3cbwJICt28ObV4FqxVhQhBFyYH9J951ODkMN2Yy9
	 /lPruNaTS4QBbgDXWWw/WvZm9Vi26uRofVH2MfGkCjqx9bMogjUZfEOfIxJUh6NFyow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z5eDsbRyDnup7D4YkMpp9YK16yBmMIFB/e6jN8TKhnI=;
	b=ly3KUdnFQz6wrVm8AhoR1sNczReNVC97aVJaNvdT4y7m1h3ygvA7TR+dyGA1qMm7Lw1W
	 tisfVGhWC6jqa0wI6b+n4HF18EvVkKhOx2yXWAjSBiTotSFLPcoZaMwoB0R4vcB6K4aXe
	 I/dF5l8u1o85iVC6rJgbGKImot7CkUv3Lx+Ze7UCsB/U7Pin0uWbyf5Vdkzkl+SPPGaMJ
	 27G9LaLGa1RhWOzvIHJpJFuWKw0p5sm+15Jb0rZ2dPpd2mcB/boNTO9cXObplChTIg0s7
	 B1UBxGcR4rAzCDIUxmwlUfG0HBdbMmSKCI3n5AH0L9OQZZ4WraoZHf+3XrftnaRo2DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luTlxa1Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EAA606A685
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 14:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luTlxa1Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4065C1F000DB;
	Mon, 28 Dec 2026 14:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467130;
	bh=z5eDsbRyDnup7D4YkMpp9YK16yBmMIFB/e6jN8TKhnI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=luTlxa1YjVE5GBnclbIeYzPHXpKymPvv/Igh5EdMwn+iqD3pGivVPtYDO+hxXuHhB
	 16TyekwiEf85bdy5xhTVsDVOb7nFqQ1iWGK2lKaqpfh2F3x4+yutAiOESyTHd6YKXT
	 WW0QSXQP1z3PtiXXxZYOchgrwyG7SuPEd+XokQVJNx25zXTvsvaPAxx8Y65DRATPYZ
	 9ZM5V4bm3r/apKMpw9x5dFX5TzwG9aBTpSP8ks7eb277jLS3yHja61POsLU4gM5pNI
	 l3ud52eabwdctUSSuygmmOQEQmR808DoBfNPT51rAjhmyEJ16pBTe+em7Hh3ADMmZI
	 lCg5VG5WnZ++w==
Message-ID: <sashiko-outbox-290514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/6] usb: dwc3: qcom: Add firmware-managed resource
 support for SA8255P
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 14:12:09 +0000

Sashiko has finished reviewing this 6-patch series:

- Patch 2: no issues found.
- Patch 1 ("usb: dwc3: qcom: Keep wakeup IRQ enable/disable bala..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 3 ("usb: dwc3: qcom: Recover controller state after powe..."): 2
  potential issues (1 High, 1 Medium)
- Patch 4 ("usb: dwc3: qcom: Restore VBUS override after system..."): 2
  potential issues (1 High, 1 Medium)
- Patch 5 ("usb: dwc3: qcom: Support firmware-managed resource s..."): 4
  potential issues (1 High, 3 Medium)
- Patch 6 ("usb: dwc3: qcom: Enable VBUS override at probe for d..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and
3-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228135115.2721=
732-1-faisal.hassan@oss.qualcomm.com
