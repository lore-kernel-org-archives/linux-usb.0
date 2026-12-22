Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797961009;
	b=HxUxa9E4V36U5gTfXBvsTXypKgDvM/WzQMzbxT8rTHoVSZME7k/w2VeS1V67wWc5MGHf
	 cHWsPW3E0skoLnos1ebNLyx1FGHNkfhfJezruoIi//kquG3WpIH7HOKPqqI9bunmYp2IK
	 8LEpNPF+SqrPRqgvuqn01hIpZeyljj268fFio9O80gxXy8FlK6KUgkuQ/Lk5fVpi/oqRm
	 g92sUsSd/GRc5OZPe1QlOvlwhoWjE0ONnQ28MFH+sTKthNTWF9+0n71DhoIwj4dqBt++i
	 Ba1JEtORhuhf50Mip9yn1K+BP8FP+yZrDg0zjB5+Gm8UvRtrT3Na3RTAkHvhpfh+tQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961009;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=NnhwvJHZvmZh2uwT0RjZRfgLf1/OHCX4ZTzj6LzOmHs=;
	b=SZF3jv9nX2ef6VrxnE75O/5RGdYb6dF1vuz1Ja85mv26x8LFM1wFlnaCd29jPX2MSvnl
	 l+pEsvhiPf6B3zAMdfwrrBlbv/tUOdgbuPk1K+B0U9pqLdqA5NxShrvXhtyYbcwSXK4xL
	 5OOpKrbI+/24v7SJ/WAo101J7ElOuwGeYLXTlT59EdYGHq5naP7c4jpbuYn1enUhwPgiR
	 CaupQCUIhjZL7gYHtvK05BPuCZchE6V6FFb1yUQ6I4Z+G83e4Us1+A8J8V/ZerO6cy5kp
	 IfY+EHaqThn6FeJ/zx1OGy7HkQpwoVMbsm1yG/E1pG5YMsW1Tq0anY4eBjutOBJnKog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=VwoUtC+U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5EB606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 17:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=VwoUtC+U
ARC-Seal: i=1; a=rsa-sha256; t=1797960977; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=n9j48TcDv54HXhtxdkTS9kcPGrEi5xTAa2IZyHW2+fG0Fhu3tfnQwPWBgdRR73F0BDhYqNitFiPOoF0StNBfLrYM+PL3RhtXSOMW9IZIdz/JjkPm3uJpd1J91z6KbCdK5Wttwz6tBIIqROfw+TWjxnYt9pasvThKtl1eANM1WZk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797960977; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=NnhwvJHZvmZh2uwT0RjZRfgLf1/OHCX4ZTzj6LzOmHs=; 
	b=jfc074mdSxmME2DdpnEWnQPmADyBG+7C6bb2by5YJ2FBMN4bPUl4NOMw8BX28xw3Z8GXVG3N3HcPbVyzvcQ9x1giEGNJv3G165+xosKfxrKixy8Y0gWzWubI/EAoLUSGZ4Y2s6SMnxGiFGfOUr9Oc4U+duqrHfTgdJ92pyHmKMQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=VwoUtC+UGzgTVYoidTTqJ/WzrgTkJS7TRaLUT/1JSvRjaglaD0/l40zK7yDjDvhLWKUgJXUQDedQpGF66pnebnd33/FrXlGtzGz0vc2ybvu9U2w7gosbkJZXmrNUYMJ5apVzNiAMAdtly5VnGbe2whw4wesSISj9kMwUe7wF+OU=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=NnhwvJHZvmZh2uwT0RjZRfgLf1/OHCX4ZTzj6LzOmHs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797960973213834.5436803982795;
	Tue, 22 Dec 2026 09:36:13 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 778D1DBA333; Tue, 22 Dec 2026 18:36:09 +0100 (CET)
Date: Tue, 22 Dec 2026 18:36:09 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Heiko Stuebner <heiko@sntech.de>, Alexey Charkov <alchark@flipper.net>, 
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, 
	"linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>, "kernel@collabora.com" <kernel@collabora.com>
Subject: Re: [PATCH v3] usb: dwc3: rockchip: fix gadget mode connection post
 PHY reset
Message-ID: <ayqqEzK0U6Ftz3If@saturn>
References: <20261217-dwc3-rockchip-fix-gadget-after-reset-v3-1-c1384d38420e@collabora.com>
 <aynUmXnMipAkncqC@vbox>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="lwogedm556t5nt2h"
Content-Disposition: inline
In-Reply-To: <aynUmXnMipAkncqC@vbox>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.951.36
X-ZohoMailClient: External


--lwogedm556t5nt2h
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3] usb: dwc3: rockchip: fix gadget mode connection post
 PHY reset
MIME-Version: 1.0

Hello Thinh,

On Tue, Dec 22, 2026 at 02:00:47AM +0000, Thinh Nguyen wrote:
> On Thu, Dec 17, 2026, Sebastian Reichel wrote:
> > Gadget mode does not come back automatically when replugging the USB-C
> > cable in swapped orientation due to the involved PHY reset.
> >=20
> > The problem is that the port ends up in SS.Disabled during the reset and
> > does not recover from that. A falling VBUS edge generates a disconnect
> > event and dwc3's disconnect handler then moves it back to Rx.Detect.
> > Such an edge can for example be generated by forcing the software
> > controlled PHY VBUS signal.
> >=20
> > But having to force VBUS on, then off and then back on again makes no
> > sense when we can just bring the state machine into a good state
> > manually. This also avoids the necessary wait times for the VBUS
> > changes.
>=20
> This description sounds like an optimization to avoid VBUS toggle
> delay rather than a fix, but the first part sounds like real bug.

Let me try to describe in different words, starting with a
reproducible step-by-step bug report:

1. USB-C cable is plugged into Sige5 (Rockchip RK3576)
2. Other end is plugged into USB-A port of a USB3 hub
3. Sige5 is configured for USB gadget ethernet
4. USB network Everything works
5. USB-C cable is unplugged and plugged back in reverse orientation
6. PHY needs a reset, which triggers the reset in the DWC3 Rockchip
   glue
7. USB network does not recover, but can be brought back by dropping
   the USB gadget device and bring it up again from userspace

My understanding is, that the reset results in DWC3 getting into
SS.Disabled and then getting stuck in that state. To leave that
state there are two possible paths:

1. The PHY can force VBUS off and back on. The falling VBUS edge
   will result in the dwc3 state machine moving from SS.Disabled
   to SS.RxDetecting. The advantage is, that the workaround is
   fully contained within the PHY driver. The disadvantage is,
   that it is slow because we need to wait after each VBUS update
   to take effect. Also it does not seem very elegant as the VBUS
   update would just be done for its side-effects.

2. Just update the state directly from the dwc3 glue driver in the
   reset handler as done by this patch.

> So what actually fails? No enumeration at all? Speed fallback?

The usb network gadget does not come up at all at any USB speed
without manually restarting it from userspace.

> Why doesn't the Rx.Detect request from the disconnect handler take care
> of this on unplug? Does the phy reset happen after the disconnect was
> already handled (ie. when replug)?

PHY reset happens after the plug-in. TCPM handles the USB-PD
communication, which includes cable orientation and mux
configuration. If that changes the PHY needs to reset. TCPM needs
some time to exchange USB-PD messages to figure out the
orientation/mux. So the PHY reset usually happens a bit delayed
after the actual plug event.

Greetings,

-- Sebastian

> > Add a new helper function to the dwc3 core for this, so that the glue
> > code does not need to poke into dwc3 gadget internals and the
> > requirements are documented.
> >=20
> > Fixes: 23223c5c41b0 ("usb: dwc3: rockchip: add USBDP PHY reset quirk")
> > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> > ---
> > In v19 of the Rockchip glue driver I've dropped the gadget mode fix to
> > speed up processing of the main problem fix. The gadget mode fix
> > contained in [v18] was completely different from this fix, as I figured
> > out the actual root cause in the meantime (see patch description).
> >=20
> > [v18] https://urldefense.com/v3/__https://lore.kernel.org/all/20261021-=
b4-rockchip-dwc3-rockchip-glue-v18-7-60000d03fca2@collabora.com/__;!!A4F2R9=
G_pg!cc24jNhTQZm706O6wuIPNsl7FOIM4Rk_DGNWX7jn6LCaMPUOMYorJE_tnDFiaR6z9ah6SQ=
8bpdSw_c_xs7foFppqRCEcu0APEA$=20
> >=20
> > Considering the patch is different I started at PATCHv1 again. IMHO it
> > is something for the 7.5 cycle (i.e. fixes branch)
> >=20
> > I will work on the other comments on v19 post-work separately, as these
> > are fine for the normal (for-next branch) and independent of this fix.
> > But the Sashiko feedback nicely shows it would be good to have the
> > __must_hold annotations for some better locking analysis :)
> >=20
> > Testing was done on ArmSom Sige 5 with USB gadget network exposed. I've
> > tried USB3 cable in both directions, USB2 cables in both directions,
> > back to USB3 and all work at the expected speed. I also tested adding
> > with 'maximum-speed =3D "high-speed";' added in DT and that also works.
> >=20
> > Changes in v3:
> > - Link to v2: https://urldefense.com/v3/__https://patch.msgid.link/2026=
1216-dwc3-rockchip-fix-gadget-after-reset-v2-1-42d7f8899739@collabora.com__=
;!!A4F2R9G_pg!cc24jNhTQZm706O6wuIPNsl7FOIM4Rk_DGNWX7jn6LCaMPUOMYorJE_tnDFia=
R6z9ah6SQ8bpdSw_c_xs7foFppqRCHzr14bqw$=20
> > - Check DCFG for SuperSpeed, as link state 4 means Disconnected in
> >   HS/FS (Sashiko)
> > - Return set_link_state() error and warn in the glue driver (Sashiko)
> > - Move glue.h declaration out of the skip_core_init_mode section
> >   (Sashiko)
> > - For the Sashiko race condition, see last point from v2 changes
> >=20
> > Changes in v2:
> > - Link to v1: https://urldefense.com/v3/__https://patch.msgid.link/2026=
1215-dwc3-rockchip-fix-gadget-after-reset-v1-1-404e18513ba2@collabora.com__=
;!!A4F2R9G_pg!cc24jNhTQZm706O6wuIPNsl7FOIM4Rk_DGNWX7jn6LCaMPUOMYorJE_tnDFia=
R6z9ah6SQ8bpdSw_c_xs7foFppqRCGUQ9VMsA$=20
> > - Check DWC3_GSTS register instead of current_dr_role (Sashiko)
> > - Check that state is DWC3_LINK_STATE_SS_DIS (Sashiko)
> > - Create a dwc3 helper function for the state recovery (Sashiko)
> > - No special handling for disabled/failed PHY (Sashiko), as the
> >   SS.Disabled check limits this to links that are already stuck
> > - Do not fix race condition reported by Sashiko, this is a pre-existing
> >   issue in dwc3_gadget_run_stop(), that should be fixed separately
> > ---
> >  drivers/usb/dwc3/core.h          |  3 +++
> >  drivers/usb/dwc3/dwc3-rockchip.c |  5 +++++
> >  drivers/usb/dwc3/gadget.c        | 24 ++++++++++++++++++++++++
> >  drivers/usb/dwc3/glue.h          | 17 +++++++++++++++++
> >  4 files changed, 49 insertions(+)
> >=20
> > diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
> > index 75715b7e85cc..c600e27024e3 100644
> > --- a/drivers/usb/dwc3/core.h
> > +++ b/drivers/usb/dwc3/core.h
> > @@ -1715,6 +1715,7 @@ void dwc3_gadget_exit(struct dwc3 *dwc);
> >  int dwc3_gadget_set_test_mode(struct dwc3 *dwc, int mode);
> >  int dwc3_gadget_get_link_state(struct dwc3 *dwc);
> >  int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum dwc3_link_state =
state);
> > +int dwc3_gadget_recover_ss_link(struct dwc3 *dwc);
>=20
> This is also in glue.h. Can we remove this duplicate?

Ack.

> >  int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigned int cmd,
> >  		struct dwc3_gadget_ep_cmd_params *params);
> >  int dwc3_send_gadget_generic_command(struct dwc3 *dwc, unsigned int cm=
d,
> > @@ -1734,6 +1735,8 @@ static inline int dwc3_gadget_get_link_state(stru=
ct dwc3 *dwc)
> >  static inline int dwc3_gadget_set_link_state(struct dwc3 *dwc,
> >  		enum dwc3_link_state state)
> >  { return 0; }
> > +static inline int dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
> > +{ return 0; }
> > =20
> >  static inline int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigne=
d int cmd,
> >  		struct dwc3_gadget_ep_cmd_params *params)
> > diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-r=
ockchip.c
> > index 25bf2794c1fc..e7776dfedebd 100644
> > --- a/drivers/usb/dwc3/dwc3-rockchip.c
> > +++ b/drivers/usb/dwc3/dwc3-rockchip.c
> > @@ -58,6 +58,7 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_=
rockchip *dwc_rk, int port)
> >  {
> >  	struct dwc3 *dwc =3D &dwc_rk->dwc;
> >  	u32 reg;
> > +	int ret;
> > =20
> >  	scoped_guard(spinlock_irqsave, &dwc->lock) {
> >  		dwc_rk->phy_reset_active &=3D ~BIT(port);
> > @@ -66,6 +67,10 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3=
_rockchip *dwc_rk, int port)
> >  			reg =3D dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
> >  			reg &=3D ~DWC3_GUSB3PIPECTL_PHYSOFTRST;
> >  			dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
> > +
> > +			ret =3D dwc3_gadget_recover_ss_link(dwc);
> > +			if (ret)
> > +				dev_warn(dwc->dev, "failed to recover SS link: %d\n", ret);
> >  		}
> >  	}
> > =20
> > diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> > index 702cbc8475a8..88188f4d29ff 100644
> > --- a/drivers/usb/dwc3/gadget.c
> > +++ b/drivers/usb/dwc3/gadget.c
> > @@ -140,6 +140,30 @@ int dwc3_gadget_set_link_state(struct dwc3 *dwc, e=
num dwc3_link_state state)
> >  	return -ETIMEDOUT;
> >  }
> > =20
> > +int dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
> > +{
> > +	u32 reg;
> > +
> > +	lockdep_assert_held(&dwc->lock);
> > +
> > +	if (!dwc->pullups_connected)
> > +		return 0;
> > +
> > +	reg =3D dwc3_readl(dwc, DWC3_GSTS);
> > +	if (DWC3_GSTS_CURMOD(reg) !=3D DWC3_GSTS_CURMOD_DEVICE)
> > +		return 0;
> > +
> > +	reg =3D dwc3_readl(dwc, DWC3_DCFG);
> > +	if ((reg & DWC3_DCFG_SPEED_MASK) < DWC3_DCFG_SUPERSPEED)
> > +		return 0;
> > +
> > +	if (dwc3_gadget_get_link_state(dwc) !=3D DWC3_LINK_STATE_SS_DIS)
> > +		return 0;
>=20
> Can you address Sashiko's comment regarding this:
>=20
> "rk_udphy_power_on() runs rk_udphy_run_reset_handler(udphy, false) both
> on rk_udphy_setup()/rk_udphy_init() error unwinds (with PHY resets
> asserted) and on 4-lane DisplayPort reinits where the U3 port stays
> disabled because rk_udphy_run_reset_handler() checks udphy->sw_mode
> instead of udphy->mode."
>=20
> ie. SS.Disabled is also the expected state when the phy isn't in usb
> mode.

I would expect it to just fall back to disabled after not detecting
anything. I have a USB-C to 4 lanes DP adapter and will do an explicit
test before sending v4.

> > +
> > +	return dwc3_gadget_set_link_state(dwc, DWC3_LINK_STATE_RX_DET);
> > +}
> > +EXPORT_SYMBOL_GPL(dwc3_gadget_recover_ss_link);
> > +
> >  static void dwc3_ep0_reset_state(struct dwc3 *dwc)
> >  {
> >  	unsigned int	dir;
> > diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
> > index 6c27cedadf66..c7767a73d8c7 100644
> > --- a/drivers/usb/dwc3/glue.h
> > +++ b/drivers/usb/dwc3/glue.h
> > @@ -69,6 +69,23 @@ int dwc3_pm_resume(struct dwc3 *dwc);
> >  void dwc3_pm_complete(struct dwc3 *dwc);
> >  int dwc3_pm_prepare(struct dwc3 *dwc);
> > =20
> > +/**
> > + * dwc3_gadget_recover_ss_link - Restart SuperSpeed link detection
> > + * @dwc: Pointer to DWC3 controller context
> > + *
> > + * Moves the link from SS.Disabled back to Rx.Detect, if the controller
> > + * operates in device mode configured for SuperSpeed (or faster) with =
the
> > + * pull-ups connected. Otherwise this is a no-op. Glue drivers can use=
 this
> > + * to recover the link after the USB3 PHY has been reset externally, w=
hich
> > + * may leave the link in SS.Disabled without the controller ever leavi=
ng
> > + * that state on its own.
> > + *
> > + * Must be called with dwc->lock held.
> > + *
> > + * Return: 0 on success or if nothing had to be done, -ETIMEDOUT if the
> > + * controller did not become ready for the link state change request.
> > + */
> > +int dwc3_gadget_recover_ss_link(struct dwc3 *dwc);
>=20
> Please rename this to something like dwc3_gadget_request_rxdetect(). We
> have Recovery link state request, and we don't want to mix the 2 up.

Ack.

Greetings,

-- Sebastian

--lwogedm556t5nt2h
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsqtQYACgkQ2O7X88g7
+ppZTxAAjDi/IrpvvvZOBM7xuuQMp1Afhev3zOea0h9sUpFxDelrMMv9dKqQa+mR
OVUhcyQRf7dGuDozKpYZZ4H0GXuId+BFCPbkjH26icbn2Txe1a1YYek7juuhX1Dj
kLem+IH9T1/HsQ6BshOtVGgOCOhPMF9lZ30R9GZbn1RokdLVu3bqC3XzN9kMKIXs
VRdKqx+gjilZTUNOoxWtBb+JslXtNpJq7zV1osJoCqfjVEsxsnVR633JEOwH7GJV
XKdo3+HSJI7oT5i+2hzJr9Sx1YLmE1IinWMa1+zh68Jm260NSIvpqfPDw7Xa8cwC
2sLoXA9XtHmRrbq62+AVPuJrN3zH1pqVFHFYWdMKSGNEmDJpy2XdC1yJVHqTR4LJ
k5VwBWSlex+MaQ7Hp1rZMVMeaNnrvN6yZ32d7hsOrJxeJieEc3UZKV5A0nYLVQ8J
pMw93p3ewGG5oFmGdPXE0V8MamG4DmqHKKlwMwIqXDIDiTXhzjpXkX/RKrqSrA7W
ikli288nTG7Ihtdpb9eGfK076v6wmPmaqURyjjziidrONs/zn9lTNj2Qv2seC67x
JqLGE/qMNzsM9Is701rp0x0EQ6yRd8eU+BixNEUmSftyvcR65an+VarCELRC/ESQ
XUXlIHwBry6/b8NVY5CkxWC38JpqcwH8J/8q4yvQErX2j+e+SkI=
=Jnod
-----END PGP SIGNATURE-----

--lwogedm556t5nt2h--
