Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715515;
	b=1RdZAbjpXim0MljFxlJFpH1ldtQ0vZjbw36UroSlfizinaz+V1QUP0hZAu3RdUFIgNnf
	 lTW+C+yyqBM0mQv3fMyTEjIm2hgpn4ShjvmJW303UdhLzQ8pDzs6wdPJnKSD1zBdqsKae
	 +TUvH1prn1FIOEtWqq10pV92mXlBLu/MHV4e57I2HLbVvq63aSVXVKjbFkvxpl8Ox8OIZ
	 CE5oslUiw+gyyuKkYCq3eznMn5UgLQpf++y9N+/x+aPUae8A06PNO6k1W7hRf4ECk+J0x
	 A8hxX6Sy0W5D8Nkgm16xIyDLL9IM5vBzrESRthnOusSgCOI5QA2V3BrJfc8QFl8DIag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qN5oUWBS+sQyqpWgMR4awPMqGxROTTgnH4JhLu27b9Y=;
	b=KL2nxnQLjiCT2liK1ET1idcBWxnsJJ8U1hZyTgKP+e40L9H2GY21XZE+0X5svoE9l/zI
	 1+igi5xnNMLpZKTAhsB2UKRwtMZbkHnfst/aNiggHI6nMvx93N9P5ZSg+XVf5VViLqnpY
	 1VFxDkNv2MiUSpahiHeDaL6jmB/Uf2M6STnfnpeEnCAbWsMoktbq8Iht9voANhieu6aN+
	 v1FZWQCREOzVINkR0OpxEr6M9MZgFzu+N5FQCuXOT4pF+VEcoEvirQf90kW8N5UtxiOGG
	 s1OSxBfTQgY3045cTo2V6pruSbsfXuZuXSjGWADr+hiQIqayJKKzBXpP/OlY+aMGTOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/ZzaTgH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F619606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 07:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/ZzaTgH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCC851F0092B;
	Tue,  8 Dec 2026 07:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715514;
	bh=qN5oUWBS+sQyqpWgMR4awPMqGxROTTgnH4JhLu27b9Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=m/ZzaTgHug4jfeYO58BEiV7twEf0qtzntI9sI2gPWWtAj1Ft8Uaxkh7vsXjBoBc90
	 GnLLiso7ejXwSqTS+KR6wryFjdQgRXQf6me7iRseaxan4nBO+uHmhtOzX0MLKAyNim
	 pLKkDuUPqUQZ7Z64808tcMudxyyVX6sg3fOP5HqaNMJ+tXYMA4u4WmcXyW+pHrnyd/
	 IwclEk5/a4PIC15ylhywyysReOIniAEqe3IF6jrjJNjxy8cM5+bzYRzA60J32us7QH
	 3iYZIxVwqCEtL7JNwDHXqvruTqXOhpoKgtbWoMg+YCcfzMHTzIjIDDx1yjZVaSyjqi
	 lbIQNCCymHXqA==
Message-ID: <sashiko-outbox-255932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: configfs: treat UNICODE_MULTI properties
 as Unicode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-usb@vger.kernel.org
In-Reply-To: <20261208072352.3800545-1-piyus@iiitd.ac.in>
References: <20261208072352.3800545-1-piyus@iiitd.ac.in>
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
Date: Tue, 08 Dec 2026 07:38:34 +0000

> ext_prop_data_store() keeps the data_len of a Unicode extended property
> (types 1, 2 and 6) in UTF-16 bytes, twice the stored string plus a NUL,
> and ext_prop_type_store() doubles or halves data_len when the type
> changes between those and the binary types 3, 4 and 5.  Type 7,
> USB_EXT_PROP_UNICODE_MULTI, is accepted but is in neither group: after
> type 1 -> 7 the doubled length stays, and ext_prop_data_show() copies
> that many bytes from a buffer about half that size.  Writing type 3,
> 64 bytes of data, type 1 and type 7, then reading data:
>=20
>   BUG: KASAN: slab-out-of-bounds in ext_prop_data_show+0x81/0xa0
>   Read of size 128 at addr ffff888045abfa00 by task x/9429
>    ext_prop_data_show (drivers/usb/gadget/configfs.c:1339)
>    fill_read_buffer (fs/configfs/file.c:68)
>    configfs_read_iter (fs/configfs/file.c:88)
>    vfs_read (fs/read_write.c:554)
> [ ... ]
>=20
> Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descr=
iptors support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208072352.3800=
545-1-piyus@iiitd.ac.in?part=3D1
