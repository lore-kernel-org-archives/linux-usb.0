Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742797;
	b=QkRIzeO9yfgcT4wHLgnzoCZPQdMeZbIcUA0M8qRJ70OPVmlwWeKkndUlmtbR3It2l/Rh
	 zAg4zsYwEv5LRwpdrDU2zZMLXkAgCr5JToNqBOp5KsakHMOlkuT3+fF4OaIH44d27Jcly
	 3w7qoME0iwFJGzNHSGGutwKDKVopZ9kNv68bOtVlQs1HOCLV1nNqHX4R+RWbHJDJ0VcXM
	 7VUkDNCjc78Y2Qp0/tQAGHOsAAv29xJMz/VKToeZNff7EMptjuuxbcw88dD3ks8xPE7lG
	 o5E7RnJicSnqTy86q4zi8KwCbrQpavWhgS9bYkYC6jmNgX3Gorc3MwBja+kP6tc7ucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z4O2oO9m6F3QT7UZblmhKc+vJW39yw8/+qK2n4lRRcU=;
	b=0TUL18N0gjRq8jz2Z9769qiClAVo9MKB1EajmEydu3zoLlzrJZFLCg55NXKkgkYyEGdn
	 ubd+r3k5bYNlTLclqBHQZTfb30bVP33RpVgnXbNNYUdUZu38rIHBrcASZmbX9o0h+QJ+M
	 4FG3YYsLnpksHepkaRUlaHB60muWKZQCny88budkFRQZOLHwwBV9mESyrAl8rSpymnpTx
	 BWL7xzEfX53YUX/3Ajzl20CtKmgVsNfxOzVdyXk1qxgIE6pFb8PApTdFdjG80RR2q6XfD
	 vVFDbWwxcajLlF5/h8oMusXbf8cAnAG1OjcQ0qLySbMuh0tFM+XdLOEPebVeSbBJHxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgIY8Uxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A09606A31D;
	Tue,  8 Dec 2026 15:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgIY8Uxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914871F0092B;
	Tue,  8 Dec 2026 15:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742796;
	bh=z4O2oO9m6F3QT7UZblmhKc+vJW39yw8/+qK2n4lRRcU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XgIY8UxcAo4uRcmJK4/5kzvkl6ueQH/N4ATEldKgBQ1aDwSuYPu8e7/BSk7elkW8g
	 GeXkzaZuKrsPLZDrHO+mOP4qL6KMXMYznMMdGkRky/ey5fgmXjdv9wMMGfN+EU/Sce
	 qEXC6CkiOZvL3Zse+AsjCKzwuRfWGjTOqTpL+ZL7BoBnlk7ishJUf9f1UpU4TbWcLS
	 ZFySg9Uv1aC6uFUcNoRhuMf78gVfOe4mwQzz5OmOhuFvZ4ekknmf15e8y729ysHPS2
	 sYf7AKQ0auIUXki+1SMIDTiZ27rm1jJJdcDyqegXcYroyrdh2IFsU7c65OY/04E+MB
	 z3OwvLkXEqSgg==
Message-ID: <sashiko-outbox-256853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/11] usb: gadget: tegra-xudc: Add support for
 Tegra238
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jon Hunter" <jonathanh@nvidia.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-tegra-usb-v3-8-64bea49895d1@nvidia.com>
References: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
 <20261208-tegra-usb-v3-8-64bea49895d1@nvidia.com>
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
Date: Tue, 08 Dec 2026 15:13:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] reset: tegra-bpmp: missing can_sleep races shared ss reset with
  xhci-tegra
- [Medium] usb: gadget: tegra-xudc: probe error unwind leaks shared
  ss_rst deassert vote
--

commit 99c590301685c90ccfd83f2714790d3c23481fe2
Author: Jon Hunter <jonathanh@nvidia.com>

usb: gadget: tegra-xudc: Add support for Tegra238

This commit adds Tegra238 XUDC support with 3 PHYs and uses exclusive
device and shared SuperSpeed reset controls instead of power domains when
has_powergates is false.

> diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc=
/tegra-xudc.c
> index 475020f850e2d..dd196c20a8d1a 100644
> --- a/drivers/usb/gadget/udc/tegra-xudc.c
> +++ b/drivers/usb/gadget/udc/tegra-xudc.c

[ ... ]

> @@ -3870,9 +3897,25 @@ static int tegra_xudc_probe(struct platform_device=
 *pdev)
>  	if (err)
>  		goto disable_regulator;
> =20
> -	err =3D tegra_xudc_powerdomain_init(xudc);
> -	if (err)
> -		goto put_powerdomains;
> +	if (xudc->soc->has_powergates) {
> +		err =3D tegra_xudc_powerdomain_init(xudc);
> +		if (err)
> +			goto put_powerdomains;
> +	} else {
> +		xudc->dev_rst =3D devm_reset_control_get_exclusive(xudc->dev, "dev");
> +		if (IS_ERR(xudc->dev_rst)) {
> +			err =3D PTR_ERR(xudc->dev_rst);
> +			dev_err(xudc->dev, "failed to get device reset: %d\n", err);
> +			goto disable_regulator;
> +		}
> +
> +		xudc->ss_rst =3D devm_reset_control_get_shared(xudc->dev, "ss");
> +		if (IS_ERR(xudc->ss_rst)) {
> +			err =3D PTR_ERR(xudc->ss_rst);
> +			dev_err(xudc->dev, "failed to get SS reset: %d\n", err);
> +			goto disable_regulator;
> +		}
> +	}

[Severity: High]
Can concurrent shared SS reset operations between tegra-xudc and xhci-tegra
race because the Tegra BPMP reset controller does not set can_sleep?

In drivers/reset/core.c, reset_control_assert() and reset_control_deassert()
only hold rstc->shared_lock when rstc->shared && rcdev->can_sleep is true.
tegra_bpmp_init_resets() in drivers/reset/tegra/reset-bpmp.c does not set
bpmp->rstc.can_sleep =3D true, even though its reset ops sleep in
tegra_bpmp_transfer() waiting for BPMP IPC.

CPU0 (tegra-xudc)                 CPU1 (xhci-tegra)
tegra_xudc_activate()             tegra_xusb_activate()
  reset_control_deassert(ss_rst)    reset_control_deassert(ss_rst)
    deassert_count: 0 -> 1
    tegra_bpmp_transfer()
      wait_for_completion_timeout()
                                      deassert_count: 1 -> 2
                                      return 0
                                    access XUSB SS regs  <-- still in reset

Without shared_lock, one driver can return from reset_control_deassert() and
touch XUSB SS registers while the block is still in reset, or a concurrent
reset_control_assert() can finish after a deassert and leave the active
block in reset with deassert_count at 1.  Setting bpmp->rstc.can_sleep =3D =
true
in tegra_bpmp_init_resets() would serialize these shared reset operations.

[ ... ]

> @@ -3959,7 +4025,10 @@ static void tegra_xudc_remove(struct platform_devi=
ce *pdev)
>  	tegra_xudc_free_eps(xudc);
>  	tegra_xudc_free_event_ring(xudc);
> =20
> -	tegra_xudc_powerdomain_remove(xudc);
> +	if (xudc->soc->has_powergates)
> +		tegra_xudc_powerdomain_remove(xudc);
> +	else
> +		tegra_xudc_assert_resets(xudc);

[Severity: Medium]
Can the error path in tegra_xudc_probe() leak a deassert vote on the shared
ss_rst control and leave dev_rst deasserted when !xudc->soc->has_powergates?

tegra_xudc_probe() enables runtime PM before usb_add_gadget_udc().  During
usb_add_gadget(), device_add() can bind a waiting gadget driver, triggering
tegra_xudc_activate() via pm_runtime_get_sync() followed by an asynchronous
pm_runtime_put().

If sysfs_create_link() then fails, free_eps: calls pm_runtime_disable(),
canceling the pending async suspend without calling tegra_xudc_deactivate().

Unlike tegra_xudc_remove(), put_powerdomains: never calls
tegra_xudc_assert_resets().  Releasing ss_rst via devres does not decrement
deassert_count, so xhci-tegra can never assert the shared SuperSpeed reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tegra-usb-=
v3-0-64bea49895d1@nvidia.com?part=3D8
