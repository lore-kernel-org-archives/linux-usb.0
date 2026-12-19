Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668655;
	b=T4PTojoOSZMV3nw3SQAruITL1tt+JifGYiw2K9iIq/dKwDMWpo1rzB/D2t+YgtrfLcqw
	 IRjfAMxY4Ak9xnaPzJHLlJ3rSt/JhpUxZ7IEAWHtJJXqknFbwTv6UEG3dz7mDDZwI9Tbs
	 kGtXaSdLWzO+3yOHvqsBOOkpW2HLnupeRdaF3iAnm7IL645JI2t9pAWP91jTQuAqV9ehN
	 KnWWdkhuXrElpY2Llv53hPjhKCA8RpQNOv/hQ5Snuc0qx4z90L3YRgz3JIOFSLaL1Yp5q
	 w1heivFVS6XbY22FfJSx90EMCHsIgX99w8/cUWhXPI9vpcfJVJjqaijfrNWJyTAVaQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668655;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+s6rRFlH5ILlCkDFkxacfiHGy4j+kF7rSjD3RGFqVPQ=;
	b=V+I5/tE9onrPf+1HNBfopBE+qMyVos+3c+DQjX7XZSlEELddlg0Wu2jceYZxa3sZLZWC
	 esBzGN1oHB6916gKfXSC5M4YVIthdilW5IdBXVRXybJcFYC/C4QxVfd/uugat6sax4MX3
	 e9YwjcRtw62whXjuxvYcOpCRdUUqr8U3H1vOaYuJMjKu52osQa2pmjNDeXMfNZ2jAyu3C
	 pFKMt2Z5FnayL+j/ORMYNIj4GFcWXrUjCLy3MSrjlz1xNinhK3rfYeH14QHTEMDZQvRjD
	 xy+zXPajI+NLE3PHCKx8DOL4cVoN4MUzS1QudXQKQOIDmDhG5tWmY/OAE4VJ6Ri6q2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfuEHP42;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800C0606A334
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 08:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfuEHP42
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ABD11F000DA;
	Sat, 19 Dec 2026 08:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668655;
	bh=+s6rRFlH5ILlCkDFkxacfiHGy4j+kF7rSjD3RGFqVPQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DfuEHP421hJDiG/Tan7bX9eTUhk3/9KPaQliRy8VdE02e2eyPlz2frcPBRkhTFHCZ
	 6rctfvNIGS1xTb8lsbo/+qY92LdjzSvkg+zZRBjbALOmhe2aFfjvXtTneRYCe4I7OX
	 GUjqG/xZuWVpQJ6aNDqwQ3MT6Wb4Mi9MtjdH+voY4w0hJMZzzl9Atfzjvtz85krQry
	 MvEgaFxMeGp49PgvCGSTUB7yCewavRxF4ciiCuJuzg6heJq7AImsLoDBgQ7HTqDIwf
	 1wHy4BQoBptWmmoJsKM8MisRDCYnWautIfQruBox0aWYlZsYq6WYyIAHpvTocfik6I
	 x5tva1VD/i3yw==
Message-ID: <sashiko-outbox-279229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] USB FunctionFS: defer mm teardown during AIO
 completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeff Thomas Pampackal" <jeff.pampackal@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
References: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 08:24:14 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: gadget: f_fs: defer mm teardown during AIO comp..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218082340.3402=
819-1-jeff.pampackal@oss.qualcomm.com
