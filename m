Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140088;
	b=w0YwV1aJZBQ4xZ3WBpGtZv4YqBsHPkmjjOQO7OpTFI34E/cJ5CR0eko+/I50SFL383G8
	 I45A1xuBGUbsFt2g2nsmEU+W3DB467pArCx7nZBtikKxl0Q3Sf5Dt9f51+0Ibph9caEVO
	 cq4ccIinBrUhyvy+YGIKePiNha4NXghOOH7oWV+zjGeR15HkbsFnXEo+hPf+M9PJlPMeH
	 DPo1wUljYbbgwX+X7EmVXvC+ENiFErq03v/LgW/C0Z2mnjpnpLQsxsROdf1a/sTnVsw7T
	 OiGM7voM4S5dKB42j+6OQU729L/9dzZ0IbFcIhaCIIY/0qrbJTRrD77rXKEZ9oVHEQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4DuILvtgv6D3iNWrWhPAP0y1EnpRfVGUBNrLxkzy/vI=;
	b=QkxVMOCm9UEcUnNhqOlkR8Djz7G88CmJ/Y2xiZgtcujpKMc2IJjR1Oed1VTcDEr+LpES
	 jq5qBNtlY8R1zNxyPc+r2asaTyw8BVH5vMnm7oyMyIUM1xM6OzNImn0jTWJUhg1kWmalo
	 0D70g7hDtjA6zkyM7EYbLR7Q2fsJFTq0ZT4wri1Wb6ocW4vwa3RSVDL9RfhRqpdrTOGkF
	 HI/OG3Jh4SFuW8UFBCw0bubSDIhklCL8F2m3ID+evroje7rEpL/pn97yGbk4Q8Ggnv+Vf
	 kVV4Qej+SFdhmkHPcgsxJJ/CCxpNgkRz0k0gi8nicUbeN5R6FMEhwGwUVY9AXgyXKiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfIdvV4C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17258606A324
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 19:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfIdvV4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B8CB1F000DB;
	Thu, 24 Dec 2026 19:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798140087;
	bh=4DuILvtgv6D3iNWrWhPAP0y1EnpRfVGUBNrLxkzy/vI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FfIdvV4CQx7GI312RnXTjKDGuu1VfEwI1fKe6bRg8QXsx2btqZ334Fem2pBbdGi6T
	 5XdeBtsZA/JvI4/giM9OHtyStoB/5n6Ljut/DTtJeyJxBe1qZc6tT9xD0QUyKSy/gr
	 aDYydBQseoa9Sgt8AU5BdVmUc7wrTA2cRkzwmryax9+55umkgTel9IqKiU/2AaIffR
	 v2L3OODXOrst7zjvkvFWn7TP06lpRIJTXNbTewn+5kOopQydLipFGf0rmAlA1tCRHc
	 A5H1clXQIUKfpm80DAPOd4neabe+nkro7ojIukvDCqnJJwpunyldAT1DQg0qNuoLXV
	 AYBdbwgt7QyZg==
Message-ID: <sashiko-outbox-287649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: quirks: add GameSir Tegenaria Lite reset-resume
 quirk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Murilo Scolari" <murilo.v.scolari@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261224191407.166240-1-murilo.v.scolari@gmail.com>
References: <20261224191407.166240-1-murilo.v.scolari@gmail.com>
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
Date: Thu, 24 Dec 2026 19:21:26 +0000

> The GameSir Tegenaria Lite wired controller (0x3537:0x1093) is a composite
> USB device (Xbox 360 vendor interface + HID interface) whose firmware sto=
ps
> delivering interrupt IN reports on both interfaces after system S3
> suspend/resume unless a USB port reset is performed on resume.
>=20
> Add USB_QUIRK_RESET_RESUME for 0x3537:0x1093 so the controller recovers
> cleanly across suspend/resume cycles.
>=20
> Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224191407.1662=
40-1-murilo.v.scolari@gmail.com?part=3D1
