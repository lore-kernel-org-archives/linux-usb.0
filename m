Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242707;
	b=JnuHIbrc5mH747hGsJOCCsbUzY21gyvSy7vG+HG/SkGclP+AQ64uMQ1J/0BBBWaMMuM5
	 vCsPxnfyMbA1CmAhuVlY2AvTBc0WER8OaTd2WZzRQw1VlKGBSKO3aZ5oDPr+TcgeUBo0k
	 3jGezKSSWR0gau4uOavPaBbELBenChZIaXKQfOoJkR08YwUEd5cetj/bEqWDk+KvzyaZD
	 QMp4j7iF7O5aWehwWJregIFlAldW0gm4T2hrtoDZEwthgYreoGncuFyaVNN7R6XL+zCV3
	 stMdv1J0HFO0w7bpy9kBgE6X4WYfKw7fcTrRY8Ic2CNXqa5R8+1QUJYVgQr38c0j4KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pcl4JBQAevCUkJ7maSIf6exLE2fXt9+3cborPmNFlOA=;
	b=jf/gGFsf5Z0oyWBh82HvP4cbAuK0thRrLsQKMs8uwRbvZeZX2+PYVPTug8rNcy7KXzoT
	 uEY3YGxEJHL/ngV+mhTsZnZEEQ6xswaC5RRQwJqL8OCBnqYhS02sIJvf5RpZHbW4OdASp
	 Jk8c5/GTNqDmHLipIXernN3oRrDD5FJs5ioz2MwreSmU0gk288A+Lo/9q9QDzW5ooV78G
	 QLqJ/1Rq1RNAFElDAyn1zHNOyajw7C6KJhYYjKEegM7YtiH7NNYeYVQVFWtGHij5SrfuG
	 URhoGDIO1nNXObuHnJadAJRRG9wwT1zU43M1oM+b6QLmVQy66lNWAgOXo1ANhy/ZyPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgovyt36;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4211D606A31A;
	Fri, 25 Dec 2026 23:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgovyt36
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D41B71F000D9;
	Fri, 25 Dec 2026 23:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798242707;
	bh=pcl4JBQAevCUkJ7maSIf6exLE2fXt9+3cborPmNFlOA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lgovyt36HK6YoS+IQXAxiSrNs60hRCWCakJdin3abzpGb5MMxlW1Pgdp9q4dvBgni
	 PrBdLmS/XOc4lHLq/BahWLZpijP1U6yZLtH7X4kf4R+Fvhvt1+A89faANFfAIXybk8
	 eCUYXwY9DzUvbfp1ctipTJWp/tLizBfB0yZsWdSGna4+93641q6KL5Rsx6oOvZ520l
	 oXGEKC5D5J4BsERN4+bgCCiLElaLvWx/4L23gbSgrP/9pSgKP+in1gB0lMn6azrsQn
	 vdnUbC4paGDkOE4jbQnzkYZHWbgjx2zywcWCAeaSDn9zjb9pcRl0rYcNcCrBjruPsA
	 X394mmWSrWd/g==
Message-ID: <sashiko-outbox-288538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] usb: typec: ucsi: notify connector_status on polled
 changes and port teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261225233603.23795-2-gianfranco.mariotti94@gmail.com>
References: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
 <20261225233603.23795-2-gianfranco.mariotti94@gmail.com>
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
Date: Fri, 25 Dec 2026 23:51:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: typec: ucsi: missing Fixes trailers for bug fixes in commit
  message
--

commit 136bc4c934f6e7d0883e8d2de279dd6a00dfae42
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

> usb: typec: ucsi: notify connector_status on polled changes and port tear=
down
>
> Both ucsi_register_port() and ucsi_handle_connector_change() invoke
> ops->connector_status() after refreshing con->status via
> ucsi_get_connector_status(), but ucsi_check_connection() (run after
> attach and on system resume via ucsi_resume_work()) does not. As a
> result, transport drivers relying on .connector_status() miss polled
> connection changes (such as a disconnect while suspended).
>
> Likewise, when ucsi_init() fails partway through registering connectors
> or when ucsi_unregister() tears down a connected port,
> ucsi_unregister_port() clears UCSI_CONSTAT_CONNECTED without invoking
> ops->connector_status() to release per-port state.
>
> Invoke ops->connector_status() when ucsi_check_connection() observes a
> connection state change and when ucsi_unregister_port() clears
> UCSI_CONSTAT_CONNECTED under con->lock, and update
> gaokun_ucsi_connector_status() to reset orientation to
> TYPEC_ORIENTATION_NONE when !CONNECTED.
>
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

[Severity: Low]
This fixes missing connector_status() notifications on polled changes and
port teardown as well as the missing orientation reset on disconnect in
gaokun_ucsi_connector_status().  Should this include Fixes trailers for the
commits that introduced them?

  Fixes: 24bce22d09ec ("usb: typec: ucsi: add callback for connector status=
 updates")
  Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi dri=
ver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225233603.2379=
5-1-gianfranco.mariotti94@gmail.com?part=3D1
