Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515693;
	b=c6msSCc36Nt5/l5hnBK8f6Sf/6YQY1iwwIwemwtyeZCEfidx9z/x7w1koVxCXVqys6Ut
	 mI4snN51p/zGan/MRLSVVsCeR/dUd/dlVZ2l7j64OgE4iTTRlHBbpwE+9DbOrwBQvs6cl
	 02dfGsCFKCilqwO7s9sxU5lC+da0+I5bVjk8EIqdbcF1CwvB52zyB9lTkosMFG756bBWh
	 JpaFGsA34ZU0svwLtJFX8Q0XumjKZ3wzl82KqidsWJfYoemFx7z8713BG/SZzZtU5H57c
	 473U3FkO10r0NM1bqKNynuKblDe/FDNAjAR2AsQ3/pmDO9bx5aQ3s8C9uJQzu+Dpr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v1m/otY0PSJMF/Tk/qdmQ+SViFSXRN2sNbtueuSP7Is=;
	b=B1KYOW+y/BOFi9G52EqrsBrgEUxjBrNr4L1UZyUS1D5Zs9qQT0ohR4JYIoGGI2OAgbYI
	 ysk2wwdzSuVpE/4lX9C0KyNb2bCllIVYYhkIfJtBykVPxJjKv7JkUa8TpHhTRL/zuBSPY
	 ZlTFCGPxahqkFGPvSAiYPeFZWy0qGBvAvp/XQ/fZOVJF+NtzCISOINfGuFF51uf5+f+EV
	 c3WL1b5KOwiQiwcMkcj7szoJ1zq6XmFbS2PfR0UDf1nvgl1Bmc+curyejv92zmXhgY4MY
	 8PfpquFNXlnjfJN58WwD+0en2AX/SJ6qmkDgLZQ5j6q9wW9yaJT4puU9QQMw8MgjmhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGv3u+VC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C9E606A31F;
	Tue, 29 Dec 2026 03:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGv3u+VC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D291F000DA;
	Tue, 29 Dec 2026 03:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798515693;
	bh=v1m/otY0PSJMF/Tk/qdmQ+SViFSXRN2sNbtueuSP7Is=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oGv3u+VCJVNH0ETFSquE8Lz1GW5SmzcQP6oW6mHJHNvyJ+UX7m2FIoBWQKb4RcGuZ
	 IcgbjFjWoxMBdLZDNd5hv0vQnTG7t1Ibr2VTf9xBFhsORoDE7sQXMMhE2Iszhuq4GD
	 heNl8yI+Vajm12mej7ahj/X/jUaQwB35G5B4JUb6PIgc7xnC9csVuz7T0KwxCKI0Vj
	 3HUTPx11/29Bj6+sk8FD80TZVc6ywO9wqDQXAwRi+eHltFFjcDwStVobEvN7nmnbMW
	 NIcg1NiGMpWe0Mt4wyPwHX+jCXhSVWmnbm2HxJM6PlUnWHoOMYij9ZbXDorQnV+zPD
	 vogxcc4pE76WQ==
Message-ID: <sashiko-outbox-291130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 2/3] usb: roles: look up role switches attached to a
 graph port
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229032908.1239380-3-xiaqinghuan@mail.ustc.edu.cn>
References: <20261229032908.1239380-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261229032908.1239380-3-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Tue, 29 Dec 2026 03:41:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: roles: two-pass endpoint lookup breaks deterministic
  switch precedence
--

commit 5cb0f697c28699f329cf03c87d119276bfeb4afb
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

usb: roles: look up role switches attached to a graph port

This commit adds a helper to check remote graph ports for a registered
USB role switch before falling back to the existing device connection
lookup in usb_role_switch_get() and fwnode_usb_role_switch_get().

> diff --git a/drivers/usb/roles/class.c b/drivers/usb/roles/class.c
> index 31b30539eefbc..00b8162c31769 100644
> --- a/drivers/usb/roles/class.c
> +++ b/drivers/usb/roles/class.c
> @@ -164,6 +164,39 @@ usb_role_switch_is_parent(struct fwnode_handle *fwno=
de)
>  	return dev ? to_role_switch(dev) : ERR_PTR(-EPROBE_DEFER);
>  }
> =20
> +/* Adopt a switch already registered on the remote graph port. */
> +static struct usb_role_switch *
> +usb_role_switch_at_endpoint(struct fwnode_handle *fwnode)
> +{
> +	struct fwnode_handle *ep, *remote_port, *parent;
> +	struct usb_role_switch *sw;
> +	bool marked;
> +
> +	fwnode_graph_for_each_endpoint(fwnode, ep) {
> +		parent =3D fwnode_graph_get_remote_port_parent(ep);
> +		if (!parent)
> +			continue;
> +		marked =3D fwnode_device_is_available(parent) &&
> +			 fwnode_property_present(parent, "usb-role-switch");
> +		fwnode_handle_put(parent);
> +		if (!marked)
> +			continue;
> +
> +		remote_port =3D fwnode_graph_get_remote_port(ep);
> +		if (!remote_port)
> +			continue;
> +		sw =3D usb_role_switch_match(remote_port, NULL, NULL);
> +		fwnode_handle_put(remote_port);
> +		/* No switch on the port yet: the callers below decide. */
> +		if (!IS_ERR_OR_NULL(sw)) {
> +			fwnode_handle_put(ep);
> +			return sw;
> +		}
> +	}
> +
> +	return NULL;
> +}

[Severity: Medium]
Does scanning all graph endpoints in a separate first pass break
first-endpoint precedence when a firmware node links to more than one
usb-role-switch device?

Previously, fwnode_graph_devcon_matches() stopped at the first endpoint
whose available remote parent carried usb-role-switch, returning either
its switch or ERR_PTR(-EPROBE_DEFER).

Here, usb_role_switch_at_endpoint() ignores ERR_PTR(-EPROBE_DEFER) and
keeps scanning.  If endpoint 0 points to a controller switch on the
parent node and endpoint 1 points to a per-port mux, the returned switch
changes depending on whether the mux has probed yet.

For direct controller links, this two-pass walk also traverses every
graph endpoint twice.  Checking remote_port then parent for each marked
endpoint in a single pass and stopping at the first marked one would
preserve graph-order precedence and avoid the duplicate traversal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229032908.1239=
380-1-xiaqinghuan@mail.ustc.edu.cn?part=3D2
