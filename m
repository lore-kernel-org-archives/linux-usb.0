Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961402;
	b=MsMFpacegnGKDmOhSkBZh4xYPIy9NSXwsjue4pUkMXPRbkWdoWWTp3DLSsE9oG5ba1Uq
	 rqEd72McYv3+/XO06MTxGOE8giiFyQyGjdnYvvUrMmWkDC42dfIOEbpIGZdX0FGydU09u
	 K1Dn6xrEkWY8FpFiRtn0XCDf7a/ZRE/VHqq2cLyim45xUxp+70NT1z0LK17ZrRsjzQgUV
	 1WUeROYl54i1HeTCHhO/KfKkU27bbN5GaVAVGW78m4qjLx70BP2b2eNhSTM5o7zfMTWpl
	 qhbkYEk/We5ZKu0oNuBoPunu1o8YjIieP3FB/G4sU7uFHf+N8Tdijd5+1yXSEvfaGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8uac6Ntlt4rn3yiu2H3xNrQ0StxLcpmuSPNLALV4kLM=;
	b=RHNDOVXYSn8oKuC4JDo/qiI6IlUxpNcYWX+4C4+8KvV3oir2ud9UjZrYyn96+AHOvlzT
	 nHMPXt4ubgXfs9DhbgnAP55krw0yF2sExXvcDr8RmEkkMTl7KJf+VikNAU2DwsxmfE9aF
	 QbWZK8hoVct3hikjKpeY0sFKW9xiMJQ644rO+RKSCDWSUzd71ah9j+vvih42B2gEc90eM
	 hMDiudbXvLy/lVvu9O3NK0B8vaveJnpMM/+qqRbcwsW/yVrWCXk96rmrlA0VxcA61lqN2
	 dmVnlwiR20U8SBsyT4Ege1oxjUXXh637T/856qZgxX8yaRC+jBVqCxyVzpUtBtW77wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcMnWqdZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A7B606A31C
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 14:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcMnWqdZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1169E1F00897;
	Sun, 29 Nov 2026 14:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795961402;
	bh=8uac6Ntlt4rn3yiu2H3xNrQ0StxLcpmuSPNLALV4kLM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KcMnWqdZ5EyPgXp+g9dwFSL6rHg8EEJPXTQvP2h55684BsA3AqYpEMeDrfLaWahEf
	 q/jiFXpVN8wUusJSr1ZvD41MYDs+83XNHhiSV3z4vmExMbDRRYOCyjwMCZo+lPeXTA
	 eQzBz2C5evk0Nfjzz894V4Zz2Mo67Nzj84jCBAuSulDAs15qFiq+XKIpQI/jGxZ6Mi
	 ElImnU9m2EcnXkTP5GejRHAssQKocVKiNcy+2pdzjLfPVEVfdEe3MjZYseUGk9o3K8
	 CLn7lJqfwBnjEv/SdxdhLwlV0AW+3zds1x36BYomot5w4iSJ3do0dSGYpSolAgXOyy
	 vkiECUnXZh2xg==
Message-ID: <sashiko-outbox-239687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: midi2: do not repeat a MIDI 1.0 message at
 a request boundary
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaegyun Lee" <dreams200260@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261129140209.547953-1-dreams200260@gmail.com>
References: <20261129140209.547953-1-dreams200260@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 14:10:01 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> In MIDI 1.0 mode (altset 0) process_midi1_transmit() converts UMP data
> from user space into USB-MIDI 1.0 packets through a per-cable byte
> buffer (midi2->midi1_port[cable].buf/pending). process_midi1_byte()
> returns true when the packet it just wrote filled the USB request
> (req_buf_size - length <=3D 4) and the request was queued:
>=20
> 	memcpy(req->buf + req->length, p, sizeof(p));
> 	req->length +=3D sizeof(p);
> 	...
> 	if (midi2->info.req_buf_size - req->length <=3D 4) {
> 		queue_request_ep_raw(req);
> 		*req_p =3D NULL;
> 		return true;
> 	}
>=20
> [ ... ]
>=20
> Fixes: d6468be779af ("usb: gadget: midi2: MIDI 1.0 interface (altset 0) s=
upport")
> Cc: stable@vger.kernel.org
> Assisted-by: ZCode:GLM-5.4
> Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129140209.5479=
53-1-dreams200260@gmail.com?part=3D1
