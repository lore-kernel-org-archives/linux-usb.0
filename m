Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168297;
	b=yxgh8KH8y8xgP7VmFaSl8PMblo69XYkOI7vhKPrbYZN3Pt4cuGezq8M4nVRkrasHtkmV
	 E4GxlyYRRJqD1k11wqxuD2/MW2mPUXAd0qFGSFOmO37eNG7EKqqI1HlaXSvnqy8kEP2zM
	 G9A2PwKnXRZWsvcBpDPsb5gp99oPmmwZeIrS0cpKgjCZXZ61kk/N3HL9fom8J6ZIa/2fB
	 v852IeEHgumZ1I2aozR8MhjLeuEvfKO88SDlHP1nn7vdrq7ztQUI2P5wMd2P2+E5WNNLJ
	 orMPTvb/B/Cdhzfc5YGL6t1joeeKTAErGi62AZwf2auYOGW2yBVY1Y1PvVqnsrG+wNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168297;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A6FNx330iF5JUqFFyC+eRpY+wcHTsSyR6TFVE8ZMv9g=;
	b=gzSFsxUAJZtif5VSQneIyj3r7tud9KhhCiEP6UQRKGa7KKfNMWs1P0+nHXD/KjedzJ0L
	 srq7v6gSIsPKGm1dAwMjL2iznuZkq9/cYNOHROMqsNh4HEhk1IG4ZNQL+q9t0Z7k+bfVs
	 aHJg1bZW4kwRLYp9Pe7bTQRpzPaCPtP2CtOwP2xC//hNH76ZDE7sPAdWDQhJj5buMlNFn
	 5ozYGla9Lp4vCu4wQiTbqeRwcBbIAYJxPcYmimTz4UvAZe99RmM6DBSe8TQryduHp5hbh
	 xJS8XufLPplb6WJgdYVqeosZRNdvD4y/zRnbz9dJbjR8SNelcrnvxxxm3hH2QbrsSxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0P08qDB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FDF606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 13:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0P08qDB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D309E1F00936;
	Sun, 13 Dec 2026 13:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168296;
	bh=A6FNx330iF5JUqFFyC+eRpY+wcHTsSyR6TFVE8ZMv9g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R0P08qDBTO7xT92l/bRRjS/+Mq5YkoaA6NjjuGawJbDnTmeCvUaIOUzHAN2LCcWtw
	 ssqR/d2wckg/pfXCZQilaUTlffZWOnezO6CY95oL3s5ahNPD3IIjFdoAlqeqXvpzQc
	 g10p8an4laAPweiVr5JzOo0We+1G1nUBrhpDCNixhS8mtxKXmD69vlB3+0lip82L4D
	 L4Bi7k1Tpa9ga0qyNHZp75pO2s1hl4I6Wlv3Gg+HQe3MWd1OMiFy16JeTWrUkbsOF8
	 pgOStzwevJojP8KHTTGGwVrp+hDK79D2OoeQ7FPORgVaV+x7Nn5ovwI5bOWmBXJEzn
	 llTCUnXv4kbaQ==
Message-ID: <sashiko-outbox-266808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] thunderbolt: Defer DP tunnel creation while DPRX is
 pending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211183555.3905904-4-Basavaraj.Natikar@amd.com>
References: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
 <20261211183555.3905904-4-Basavaraj.Natikar@amd.com>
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
Date: Sun, 13 Dec 2026 13:24:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] thunderbolt: missing hotplug_active guard in
  tb_dp_tunnel_active() on freeze
--

commit 1273880d7de1a9785e1de12d147f8c07d9d54b96
Author: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

thunderbolt: Defer DP tunnel creation while DPRX is pending

This commit defers creating new DisplayPort tunnels while another DP tunnel
in the domain is still waiting for DPRX capabilities read to complete, and
retries deferred DP IN adapters from tb_dp_tunnel_active() once the read
finishes or fails.

> diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
> index 9377f04e6efa9..35c8c076199cb 100644
> --- a/drivers/thunderbolt/tb.c
> +++ b/drivers/thunderbolt/tb.c

[ ... ]

> @@ -1951,7 +1952,12 @@ static void tb_dp_tunnel_active(struct tb_tunnel *=
tunnel)
>  		if (ret) {
>  			tb_tunnel_warn(tunnel,
>  				       "failed to read consumed bandwidth, tearing down\n");
> -			tb_deactivate_and_free_tunnel(tunnel);
> +			/*
> +			 * This also retries the deferred DP INs once the
> +			 * tunnel has released its HopIDs.
> +			 */
> +			tb_dp_resource_unavailable(tb, in,
> +						   "failed to read consumed bandwidth");
>  		} else {
>  			tb_reclaim_usb3_bandwidth(tb, in, out);
>  			/*
> @@ -1971,6 +1977,11 @@ static void tb_dp_tunnel_active(struct tb_tunnel *=
tunnel)
>  			 * CL0s to work.
>  			 */
>  			tb_increase_tmu_accuracy(tunnel);
> +			/*
> +			 * This tunnel no longer reserves all bandwidth,
> +			 * retry deferred DP INs.
> +			 */
> +			tb_tunnel_dp(tb);
>  		}
>  	} else {
>  		struct tb_port *in =3D tunnel->src_port;

[Severity: Medium]
Can tb_dp_tunnel_active() run while the domain is frozen during hibernation,
calling tb_tunnel_dp() or tb_dp_resource_unavailable() after tb->ctl has be=
en
stopped?

tb->wq is not freezable and tb_freeze_noirq() clears tcm->hotplug_active
without canceling pending tunnel->dprx_work.  For non-USB4, non-Titan-Ridge
routers, tb_dp_dprx_work() skips tb_dp_dprx_poll() (which otherwise defers =
on
-ESHUTDOWN) and invokes tb_dp_tunnel_active() directly:

CPU0                                kworker (tb->wq)
tb_domain_freeze_noirq()
  mutex_lock(&tb->lock)
  tb_freeze_noirq()
    tcm->hotplug_active =3D false
  tb_ctl_stop(tb->ctl)
  mutex_unlock(&tb->lock)
                                    tb_dp_dprx_work()
                                      mutex_lock(&tb->lock)
                                      tb_tunnel_set_active(tunnel, true)
                                      tb_dp_tunnel_active(tunnel)
                                        tb_tunnel_dp(tb)  <-- ctl stopped

On Thunderbolt 1, tb_dp_consumed_bandwidth() returns 0 without I/O, so
tb_tunnel_dp() runs with tb->ctl stopped.  tb_dp_port_is_enabled() returns
false on -ESHUTDOWN, causing tb_tunnel_one_dp() to re-tunnel the active DP =
IN,
hit WARN_ON(in->group), and detach the live tunnel's bandwidth group.

On Thunderbolt 2 and non-Titan-Ridge Thunderbolt 3, tb_dp_consumed_bandwidt=
h()
fails with -ESHUTDOWN, so tb_dp_resource_unavailable() removes the healthy
DP IN port from tcm->dp_resources.  Since tb_thaw_noirq() does not re-add DP
resources, that port stays unusable after thaw until a hotplug or reboot.

Should tb_dp_tunnel_active() check tcm->hotplug_active (as tb_tunnel_dp_wor=
k()
and the other callers of tb_tunnel_dp() do) before touching the adapters or
retunneling?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183555.3905=
904-1-Basavaraj.Natikar@amd.com?part=3D3
