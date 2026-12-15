Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297495;
	b=r2xNiqRT/Hw+K6MWTFUCYTLiibcvCqDRdmyG+0rNcJavK4KV3S244uLPMJYpY6O0i+gP
	 ozjDgdu/dOM6zbr31mE22I43boiXfdNxegfi3vV4TOaYnvLTc3yWBHvyp4EBYk18lF4PF
	 wvU+mvtiwijCfyXm/vrkdi/WjL33SYM+s8O7R/iJ6ibVf4tEswshfvSXh8lZduvs2ayom
	 Ws9B43iUf8FSyKBmb7st5N5h/k1MqiT9ZuKyhA1cZ9V+T/BfoM3Xt3MzwHX/l+3QcRbO6
	 jGt6TgwrMOO9PlQ0StTh/5QEmFHVZqex6AaFF7ItyrlSWsiHcYzpzQcuEjHoPbutuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8/0tMqByRVAjCKuJLluSAXdw4MyvdsfRt1BqtF6PTGg=;
	b=MlGQ9UkeVl43F8tUyLRZaVpA1b5Z21iKsCIW6d4KutkqhXmPk2qgz8QJznxOxPNrMUgp
	 4aNP5QiaHUZlpKDoVTb+OIuqrpA6x2MmaeHAeiMN4HReIXcOjl7tBm84wOscua8cNRj+T
	 EyYMa5gSFZ+vwiLR78K4P6CLM1saKT8lkznAROVWzIu4N+mJOzcSK/hk3jRswC44YFrDf
	 59ueyteoYPsWYGwqloX1ZOplorpEflKhM0ey+4GOWZBOEydX/uIg5KqxMK+MBMhwknzyn
	 0AVxY/oizQIqL/2Zgazl7lNkceAy0G7JBQh3T7zMUGueE2Llehq7LSxTXqGHDtwwfKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThtHZKgY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C439D606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 01:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThtHZKgY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DEEB1F00936;
	Tue, 15 Dec 2026 01:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297495;
	bh=8/0tMqByRVAjCKuJLluSAXdw4MyvdsfRt1BqtF6PTGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ThtHZKgYe3Iwmzwu+JQA+JkFXNncTigw1b1GW9TZgSA2MxTrdSwiCMJJcjW3sq72p
	 LEsKbS7eIZWjX+rTdkqzQHjs7rVAiw3WiehkiWyarTY34NDQ8gu+O6Ojs9UJRcoXDE
	 6GKZcXdK/bpCcaw3u6uhLJuuvYzfIdhF29pdifsNncQqb2e8dihua+fnfQ1UDh2t5H
	 eq4e4ZWgbtMBrpx+iQr3CSWnjftS5I4W6RJpNYDNStr9Eyp1Ma9jKSi2e1zqKw0D7d
	 Y6IrCvr2DJavxia+9ZrRHVmzeO8Q1SK6g0rRN+HN3qxgewZlbZWNk3YhH3YOP5C93z
	 wt4qFjyKuwG/Q==
Message-ID: <sashiko-outbox-269750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thinh Nguyen" <Thinh.Nguyen@synopsys.com>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <81a4efa20537f9e134a82d4664acdca73528b8bb.1797296827.git.Thinh.Nguyen@synopsys.com>
References: <81a4efa20537f9e134a82d4664acdca73528b8bb.1797296827.git.Thinh.Nguyen@synopsys.com>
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
Date: Tue, 15 Dec 2026 01:18:14 +0000

> struct dwc3_properties holds all glue-overridable properties, but glue
> drivers can only set needs_full_reinit, skip_phy_init and
> gsbuscfg0_reqinfo.
>=20
> Replace the properties value in struct dwc3_probe_data with a
> fixup_properties() hook. The core calls it after reading the DT
> properties, so glue drivers can set properties that DT does not
> provide, or override DT values, including clearing them, to correct
> broken SoC settings. Convert imx, ls1028a and qcom to the hook.
>=20
> Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/81a4efa20537f9e134a=
82d4664acdca73528b8bb.1797296827.git.Thinh.Nguyen@synopsys.com?part=3D1
