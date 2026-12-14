Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262687;
	b=Or4tt8jcAuBdZ8VwHrL2/ntm4pSEB+E+M79OoOwfryzo4Nd7Jq2AYhap63Szdk1SdKAz
	 QL/5HQr8mZBoDjGe334dKwMIkjij4LlGFULJuF5shg/CxVCzlDRx3Ds7n4ItgTg89bMcS
	 Twk+uPP41Sma1JdUf0e5Id3JVq3CQGw6ebpHycH7qzJNxvOZ5wC+FuxHalk0L5SsnEBcS
	 Vad60Q/zLdcWwuYi9Lyhcazvszy4c+aCqoAXYIiWIxOQEtoooiFyDi6YOLinVuIcHJ7hU
	 qwa3Arx9bzlLUPWOEb0bxBGt2k2/YyNxWF+0REtdt0qKdb0BOXK8O5FekzeBvDnjLCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hqw6jqdyzG/KgmbeLCh0MQJM7w3FzKvudJE6fQF6jGM=;
	b=tQC30PmYalyxNJg5A41nnraXoesF6TyRwRPvJytGBIPbuvCQTJU2ZC1Rvm5eQ+ZFpeg9
	 690bnX8+2Iey2JtGJcag3ece8lns48AQsgKNuhIwNkCnFczqTIyJ/5H4rar31cc+4J7GE
	 IqNBntnX3+z3X2McmJ3S8HUeA3LZ1XB/m5m5Xo4vg/3ZOgtMmITrMUtMiP3b4pkWpFCq4
	 HNoFCxqQX3LMXCvMY3B5pTLrH7FXCvvM/ZJQsNAsgFOTENRxxfpwPtI3vjVR7DgmG39of
	 tXFgl2AnpR0eQCFwDJl8U/bZe7xUl+9nGGQfMrJOPL5MyvSyQdXQvwAzpPXAusUpPhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IVihP08/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0DB606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVihP08/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C2A21F00936;
	Mon, 14 Dec 2026 15:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262687;
	bh=hqw6jqdyzG/KgmbeLCh0MQJM7w3FzKvudJE6fQF6jGM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IVihP08/zRnyLfpuEV7nb35qjOzfQk/Ca7a2su/E4E8sSSgi7e2izdnoZzBqI47HS
	 BGytIH9am7wXgYjMSVRNC2T9M4yDvnWigfqcuRvMmvN2LHFtGTW8scIx6K2DOPFv7u
	 0IFAoHj4ch0fQd4Ln+W60hrn1vLTQoOuj3bbhsWJuE/FPZww1oLhn5n7S7UXv3GKXV
	 IFlKCgwMCsdU29xqE+vIKWFI74jtCCFQ3GzoD/aa3gHCGyZbikRBDx+fsdA6oz7n8N
	 HMtsvWEB0KXekJVbBJv8rmh0BjRr8G+75iZzbUvoYDOhYJ+Emkn3pYt7zxS8J4/kFv
	 Up7EvGmexeerw==
Message-ID: <sashiko-outbox-268900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] usb: gadget: udc: avoid tracing failed request
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Junyuan" <2058432396@qq.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_EA0DA79E3F6E868ED6C2100CB67CE80A0F08@qq.com>
References: <tencent_EA0DA79E3F6E868ED6C2100CB67CE80A0F08@qq.com>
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
Date: Mon, 14 Dec 2026 15:38:06 +0000

> usb_ep_alloc_request() calls trace_usb_ep_alloc_request() even when
> ep->ops->alloc_request() returns NULL. The udc_log_req tracepoint
> dereferences req->length and other fields, causing a NULL pointer
> dereference when tracing or perf events are enabled.
>=20
> Return early when allocation fails instead of making the shared
> tracepoint handle NULL requests.
>=20
> Reported-by: syzbot+2a7ce560c30c4ca3bc22@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D2a7ce560c30c4ca3bc22
> Fixes: 5e42d710a108 ("usb: gadget: add tracepoints to the gadget API")
> Signed-off-by: Liu Junyuan <2058432396@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_EA0DA79E3F6=
E868ED6C2100CB67CE80A0F08@qq.com?part=3D1
