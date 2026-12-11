Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965925;
	b=BIEe6R+g7J8BlBqJe7eTKAISJhv6uM7KcYmCFYW4PwVSe5iq9vG8JMPHyQ875R8lKkzg
	 JtnHl/HDZT3+gUXHBEZ8c7r45n9lkUlDJk/WHAA/dt4ow9CsDrGCosLohab6JXXAW5+PB
	 4zzCAYRAE9YduBsYRd9CVF1+MxNmizK+YZrhmuDL+ewkDFsKN2UUv2yoDEvwMz2FBDnY0
	 rk502kMvVqSt0rf1jfRg/ntJtZJcyW/2eVGPm5bTd/xKLdoH1HFtbBsUjTAwPbxI1fvAc
	 5Q1RhcSaxXuB1HTb6MozgzpT8aZKnsfsFcLapOaDjfqWFtS3LHd8zE+TznekcFomPgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CZvbzUauVmifE2+tODucvO8iuPUaHTDaEbOXK5QKFFc=;
	b=oAJMQZkdlZkSZ5+5bX+yE+SLNsEMM6siG6jhM4RWik/tNfiKsJFMUaKG2i/ywIsSvGIS
	 5DcjNwLnny+vuXVySbXHYudZrC/D6TkxkZ5aap+y+8KNHoatD1kcXMfEjLzcF3rBTO4s5
	 VWjG+vD1497lSOg4XvIS1uW4oQUbUCNvCWtFHTLSti2SBK5PdGVXXD34vVlR/OOlmEECU
	 sK35kXS7x6rh+k+u5wzpiqTHglpHJXG0d3nXhIa06kf/d3wcOMh+PG81FQ32oUqlwy7Yi
	 c3bZH6DD6R/1vNfvddk3HwBYW5XLUHvZX8ezDTiPzWO7ulPEuf6JGTbh/v+UoSkQ+iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJMxzRTr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E24C606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 05:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJMxzRTr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBFC41F0092B;
	Fri, 11 Dec 2026 05:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965925;
	bh=CZvbzUauVmifE2+tODucvO8iuPUaHTDaEbOXK5QKFFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JJMxzRTro/EmoxrPeSt/hedzw0DLnYKIwNO+oXqFaM9Wc3f47R5T9rtqTGea2telV
	 rwuDV2LI6PPBuZs2pjV2Uc9y5/J+Stbu0i8Qfly29HDOKlDp2JeEnkVRZR0W13kXMm
	 IBbXNM+AQfUiZhzhM2Gy3lbiiTzvgkUaehW//xVNVnjIALcGbgiIvl01i55EVb3TDw
	 o90P4SJ62ZPzJIzFovfeUAjHrctYOoyRUWSqnwj2+kws+IzqKXCOfygbyx9v1kqhO9
	 s+eP+2FrcBQlHLT3nbQhtg5hehkqwOPKZeoMWJ5zDVa0+GNLI2UhKRW62DMiOUHbX5
	 znIRAGkHBe02A==
Message-ID: <sashiko-outbox-262596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: configfs: update ext_prop_len on property
 type change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211045558.71072-1-dennylin0707@gmail.com>
References: <20261211045558.71072-1-dennylin0707@gmail.com>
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
Date: Fri, 11 Dec 2026 05:12:04 +0000

> ext_prop_type_store() doubles or halves ext_prop->data_len when a
> property changes between a binary and a Unicode type, but leaves the
> interface total in desc->ext_prop_len as it was.  ext_prop_data_store()
> and ext_prop_drop() later subtract the new data_len, so the total no
> longer matches the properties and can go negative.  len_ext_prop()
> returns it as the dwLength of the extended properties descriptor.
>=20
> For example, writing type 3, 100 bytes of data, type 1 and then "hello"
> to a new property first leaves dwLength 100 bytes short and then makes
> the host read dwLength 4294967259 for a 63-byte descriptor.
>=20
> Update desc->ext_prop_len around the data_len change, as
> ext_prop_data_store() already does.
>=20
> Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descr=
iptors support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211045558.7107=
2-1-dennylin0707@gmail.com?part=3D1
