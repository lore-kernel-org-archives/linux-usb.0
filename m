Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897768;
	b=d/DYQJ96FToyxtEyRYFr2IeGdBMNYcmhUrnbtqYOtvYuBfSKNYhyDkNuxYLCq7RXMwHo
	 VXuIjONKq/vqedigT8Xi8bDkVcCU/W5lgBrKHVkNWY3ydfc9EnQV/NT1DuuZB3fnL00IK
	 61xdPhavQ7AOCnBWb6frL9UDvGhvYInElIE6M+AR++JpZXWYcWxnXSwX2L4E91AnJGACI
	 CneGos7RCcbJx87SA2mmRZlIp5tpiAr/DgU6tLLybY2+kAFYjDQSrw73VNM4E0VQMECKy
	 t3IJm9D/u1irh4nvQDxCcIRVYFEyTxRgcAdpsuKdEBkqitmzlX/aEVZp5EnXpjtjcdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897768;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ihqXE/p589WCNGfWKyM6j/+Sk975roi1QRYCTnYtblk=;
	b=hZrMqKWU0kKTScgBLF6Qhp9+N6KS/wouag4mF+g6M2PK+C1bVZyvmV/XzZM/6UopCzbx
	 I1H/lkxdC94ZNlUMw3ygCrtFGE8sLMR0XR6H7fyuCQNGWCBJOHZwYgOGgo7dJBvomNJzJ
	 ENr46v3Iwkpkm24GR2FifMS4p41rQQJTF6iFDaJ1fUj1B57VfqmFb4rhbCBy13rdLO07d
	 7CeuYsHUOz5xgzyeGg6YoIUgHxOMxZo/wupHEbE9EunubavKZGEUjM0QDZTZCUmSPWIXm
	 4ehFFHj5kJO2uu1v7UAYnhdZlqOjeVDtGuoUHk+yXSrw1RXJ7velig5S47T0/9XiBhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAVjkIGS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D135A606A331
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 10:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAVjkIGS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983371F00936;
	Thu, 10 Dec 2026 10:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897768;
	bh=ihqXE/p589WCNGfWKyM6j/+Sk975roi1QRYCTnYtblk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SAVjkIGSJOy73njt+w0rbN3zZRg7SjOOa7FBasA6qR+ScpOO2iHVep3Nb3Ze/RHTq
	 86vNAPjZpIfFH+UhUZf3eqnSQLWiTmMaKe9qNQnlGqdFFBXoBT+8HHUDD4RUK5sCzi
	 K4GhyXw0o/4oWNMHFBk19J4jhtTVs/oyBAItXOiVzB0lF4IYDEXjcolwDoZyRd7wtc
	 w8iuQHMlLcOLhDZI6oa41uJNaKLrc3g8GvDQ5P36QsJ7WlXttUbuuf38WJaqJ8q1KZ
	 8A9YkXwrMUB62KLAG/c3IfD9WmzmqwOTMF22IR3Jr6VSgO1xe1lU8RiJT79Uoh2u+N
	 N3EBHxWx/A5tA==
Message-ID: <sashiko-outbox-260765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] Add USB support for Mediatek MT8189 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Louis-Alexis Eyraud" <louisalexis.eyraud@collabora.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
References: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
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
Date: Thu, 10 Dec 2026 10:16:08 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-mt8189-add=
-usb-support-v3-0-c013073fe561@collabora.com
