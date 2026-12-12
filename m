Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049046;
	b=Mq1Z80hoHQTC6yl500qFSpGNNsEzzqm7Eyh5ornTpffin6buTgwdLLsYH+yfisfuDkbF
	 DlQRT9kdYKUP/H7ZfyULXFTozhPG4CU2VPm0xrWUhmHXNNPq2WuOAuDEUg31u63NUVA4o
	 +TcnXHEz1JpuMfg6/tpXOA0kaU/0KyBTxZQfjyWN/JeYa0m6YqGd+zjTcHjJiCknLvA+s
	 ns611zfSpmegFYo+AyXGm3gMz6CXvo6EouR9mxu0UYgeOqGDA6RORauUfVGSZVKPDDYUd
	 dXxoThx+HBWTfnTVJBQIE3fFp/spAf0XYgaLfsVT8K/QK73E0lkeZlVgCYIiaHHB1zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1kBg2SzaAP1oN9lMxU1SSt9ifzdCT69ncBE8lTPiDNE=;
	b=WgbpohdLMRz/6EQ4K2ec+MYjZU4vmTh0CrWrBmz+HWOtzHqPLZFUn5sEzPnXFyo9J/0Q
	 9JcvsoY4d1AU4QkYbNPv7mMQSZ7Hq5kY30ViBjo00+pMwGWRktebM3udrBeVSXKOMAYDY
	 AtvIdiCfLuun/ZFCtZGzAjpFAD6bzXAbfqHvRr2hmCEVjj/Vo3ObGU2aQkxQapXzSyqTS
	 PLZUK8amaGWUTsUcycergSmApORU8AY5npsgrFtFzOvI+nSQYm8sqtXa9BQ5JNtLWAzZE
	 qlaqge7thqgb0bH4pYYJp6KkS93N3lCCpE7ul7EiLgKHkqk5IsB7EQqOBLxVFoyVOjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIyMOZwc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCD5606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 04:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIyMOZwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9475E1F00936;
	Sat, 12 Dec 2026 04:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797049045;
	bh=1kBg2SzaAP1oN9lMxU1SSt9ifzdCT69ncBE8lTPiDNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LIyMOZwcyLS72YIpPVWr7aGdAJoEatXraByOFdZpqJ7y4AMZ+ADG9TEJ5mKK240RK
	 AnZPzzdzPS3gGyhScUEZgcinqirwAqO2pCeeQ7FvszMQABQ+UBMPW0PGJcv+hlxJqb
	 7hU0EMIzc7pY0jJbq9qD+VYv6OsJiVnKtiDZAmpmtQZe3W03FyqyVk62cbJKcS3YWm
	 0NtKOKj/9ww+n/v1TrTRgfPClxXTRRoILwMMr1xgTcCbbuMJq0eTST7m7PaoUYEPk7
	 0J7PQzVfb0HetXiw3ql1S61npmHJorDPK+5oZAE0bS9DR5AQLWx/l/2AWHXFeXD2Qy
	 H95DlF8jcJUHA==
Message-ID: <sashiko-outbox-265001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] thunderbolt: hold sg->lock across attach/detach in
 tbstream_dev_make_group()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212040229.44424-1-zihengw03@163.com>
References: <20261212040229.44424-1-zihengw03@163.com>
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
Date: Sat, 12 Dec 2026 04:17:25 +0000

> tbstream_dev_make_group() drops sg->lock after adding sdev to
> sg->dev_list and then calls tbstream_dev_attach_stream(sdev, sg)
> unlocked, unlike tbstream_group_attach_stream() and
> tbstream_group_detach_stream() which hold sg->lock.
>=20
> Without sg->lock, tbstream_group_detach_stream() can concurrently detach
> and release sg->stream and sdev->stream while tbstream_dev_attach_stream()
> is reading sg->stream or dereferencing stream->svc in
> service_update_properties() / tb_service_properties_changed(), causing a
> use-after-free. Similarly, the misc_register() error path calls
> tbstream_dev_detach_stream() before acquiring sg->lock.
>=20
> Hold sg->lock across both list_add_tail()/tbstream_dev_attach_stream()
> and tbstream_dev_detach_stream()/list_del() in tbstream_dev_make_group().
>=20
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
>=20
> Fixes: 6db21d817b43 ("thunderbolt: Add support for USB4STREAM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212040229.4442=
4-1-zihengw03@163.com?part=3D1
