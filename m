Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091666;
	b=Dkm785vpVzV/x2vOoe9hWDweAOy2dnGUt/elKBoeEPZLvjrNChWtoNmkHQAz/hGBS0hB
	 yL/u22wD864jVUUE2CeN+DQh8Ak6G+hVoFicn79EWlI8+JhC9rZNZNbJDHafJUV1BRA1g
	 rScgXD1u4YHj6ErbDSSQbq1/LZFx/37/luVhPml9DlK+ULiM3KGul1JjusKFJ/KGth3w9
	 GvO77RfdmaNH6yJh+b0vFGGoku3d4EQ76sM4LXRAHjsZpmV+wFqcixwPQv6JeIl2HT3Lu
	 pB2Xu5BnMKo+ojIBtPzsrQSu59loYhHTPZjm3D6MC04VF+JyAPpyT2mV0OTqsaEppsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Oc0lLWqSS95dehPYPkfF+0LyO0wsxAX9BNgjiwmO9w4=;
	b=hzBQW3PjOetdVjqKQPXjx3AxdXjNP/2i/4ecEZp2vdMLxR1xM50HjWR7WlHMZbJB60Mi
	 4jcQWFUktjTOeTjPJtHY9eUkM9HKwBZMZJH4VtsDJhdXZwFJKDne43XX0MpqXX6v+rEkF
	 oa1HuQ3C/sIFB3WKuhUz8Orrqedxg+2i00CkCoBRfnTGxlAqNBo3h/kOygkFEIU3qG0Fb
	 0fsjHmXV2F4+CW/JC9Pza1gP/Gb08U+0y0G4bXzTOlZXH1MjheZiOsAT3IF4IY/OFWsv6
	 WrvdQm8MKEMLR+o0YwzvMSOvJx37WtdrWsPlwSlUM0uktDAWYFW1m4S3dMJCeLkHjSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NC/bsFyq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9FD606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 02:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NC/bsFyq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F6531F00893;
	Tue,  1 Dec 2026 02:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796091666;
	bh=Oc0lLWqSS95dehPYPkfF+0LyO0wsxAX9BNgjiwmO9w4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NC/bsFyq/c7hFHmQK35HiWYUJMx7KIFMFqunwf7thaNIDnzq3cVEZbq4vsmu5EkDo
	 XD3Zfij5eYAlPE+pj6qQYyez8AxrUiF/2lAKwkr7Sd15kgj0egNNROXGERU2oklAXi
	 r2N7k77Te2SrsOxDtkOYXyIADatHQqV9Q2zJRENrz95n5S1dptoWuo6xhdjAq1PhLH
	 YtFqPKmZ6T2rh4UXb4rhPYT6ldcLiA5MmgfYKZ4bsRwEq63ESy2n2Kn4xSLQMzJrok
	 ZkoTW+L0eQUTuR+qbxawtMJD2PZ4jvctqLzvgIZFbkcScgNRTDd+dvbxTWJ6WCcpDw
	 qvs3Igua5i9Kg==
Message-ID: <sashiko-outbox-242365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: misc: onboard_usb_dev: check i2c_transfer()
 return values
Reply-To: sashiko-reviews@lists.linux.dev
To: "Siqi Chen" <chensiqi@uniontech.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261201021736.2748309-1-chensiqi@uniontech.com>
References: <20261124022500.1020611-1-chensiqi@uniontech.com>
 <20261201021736.2748309-1-chensiqi@uniontech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 02:21:05 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> i2c_transfer() returns the number of messages transferred or a negative
> error code. The USB5744 I2C helpers only check for negative errors and
> therefore treat short transfers as successful.
>=20
> In particular, if the two-message read completes only the register
> address write, the driver consumes uninitialized data from rd_buf and
> uses it in a read-modify-write operation.
>=20
> Require every transfer to complete the expected number of messages,
> preserve negative error codes, and return -EIO for short transfers.
>=20
> Fixes: 1143d41922c0 ("usb: misc: onboard_usb_dev: Fix usb5744 initializat=
ion sequence")
> Signed-off-by: Siqi Chen <chensiqi@uniontech.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201021736.2748=
309-1-chensiqi@uniontech.com?part=3D1
