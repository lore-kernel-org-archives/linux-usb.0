Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407634;
	b=vW7lDQRI3VWKBSe+9xrtNSVndyxpvXqCoDU+OfELe3loJWSiyjqL6hp2RfES3RsRRlRh
	 YPx3TaMDyKpo+c8PgBTwidg22yDb0COGkWStzFtckp9Y3820Q+E2/O+6d8yVPlW1Da1Bq
	 hVn/t6E0KNxF5ATl0bBlKWd5OBuRs53u4avpX1hz134k3Jg5XCveKRwYa/bI6GYx2R+kt
	 eQWAGBc7BtWJt3d91Q/DCa9dccVNGMYRpWTkLhOTH9neWm1oto+WzJwoozE/x0PJ9jomA
	 VfapM8pLt3VPqCUN4KXJM2qM4jSgO4tR6MlwOdbgDZE0jFqnXm/th1e85/NwicncG2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407634;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=G7iUq0oyRu7/ZYNgX9Ry/sdQ0OkiQBiMmcPPmdZDWtQ=;
	b=3ciftL6OVTplADVgB8wvJT0/ocTAF+NoSbdVzia6Y1fo79jhGyE9tZMFcX5Rk0r5r4f2
	 PngXn101xYUEG0icgRLZZZ1w+A8TXiGnit7zQrKoY6u715MakZhoSy6ClKOw8SEPB/B/F
	 R61S0MB9j72b8Qa1YJ/GaV1oKuirLP0SIIQh30Dos3uI6Gtz2Y1MC2Zl6H8aYIogZun3t
	 AJfCpZBPemn3zp3+q4lLQcPMt1QbXEZ1IX0QfWIjh+ZxfTvplD0AvF325Nii/uyoEFo/7
	 UDlk/Oeov6NEMoVxspUJAQi1XKKzWQ9BSOKGWIZ/1WX6T6k7JGWAmIHT9WyCPXU+C8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSXeuaaC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7173606A32F
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 18:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSXeuaaC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B07E01F00A12;
	Fri,  4 Dec 2026 18:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796407633;
	bh=G7iUq0oyRu7/ZYNgX9Ry/sdQ0OkiQBiMmcPPmdZDWtQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bSXeuaaCWlrYgVOrHZOUTTJFlRNCaibOvqNnZr8Xened9B94AoR+RIUi2CPDysRuF
	 /UimfQWi00kRDc7MHkN+uKr8YtSOXWn/xQLCkdgMnALrEOPQTXsF6/vgj18EneYZKE
	 OQtuaIiTortrjBtTZhOoztOTDSqi6wxNldU4c9H5Y4Eq+XFZuiRrt+fdyaJH3iAmU8
	 fa4//3VfFXR3lgFm51Be3iNB6CEJZFCr1gjPYc9bhjsXomBWbHKfMmiCPmdlaUCXR+
	 tskczZpkVH0TJb5GKIr+9uGr51JmldFGw1wNJOJX9LwWWn1JWkNwhbrb3+MAPUYzsT
	 0LrG0Egbl/bkw==
Message-ID: <sashiko-outbox-250379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] usb: dwc3: Let glue drivers override all dwc3
 properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thinh Nguyen" <Thinh.Nguyen@synopsys.com>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <cover.1796406074.git.Thinh.Nguyen@synopsys.com>
References: <cover.1796406074.git.Thinh.Nguyen@synopsys.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:07:13 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("usb: dwc3: Allow glue drivers to override all dwc3_p..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796406074.gi=
t.Thinh.Nguyen@synopsys.com
