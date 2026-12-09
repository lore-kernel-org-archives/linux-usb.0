Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801065;
	b=sIGQFS7G2yepKfKkpY5q9gGoHJy1uyKucuEtY+1puOQAvVU6/ony9GXXssQB1wufbDgX
	 /8Eec+7Vu1anRX1B8DPP1RGvuEPHgWFIbdWnnENraQq4/KRMFx21Sa+SMxsAxXGgaYyGY
	 0D3CLQFqHVSBDbBKceTPptLc5PQWGnXyL1cOYpgRUQBnq65gwAzPACd2///wLse5MWvWw
	 upJ5DtaIkFTpXE0hz9k0dah8iTlkAC7dvnAV9D+D5s+wOoqwGU+hOxKqcyqm1aXwOHBp6
	 d/Bh7xdTdMjc4Xo20oOgj7xpm72WGW+aFMsVGUb+mn06coRCg7RWkI7MuR8LR4iX5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=efLLLrXmRpfJFQzTNGqnxNu6utNjGadUHG0cxcD9V3w=;
	b=p98IUq19ixkMrQaMCUqBM9XGv7Tp3ZwDc4+2ouurZXpaoIL0Hk+B0c07oshCXcPNWEqD
	 aEW/lnLJFJnBbgceg3DETPCYINWQSuB4Nb1ejAZoSmwc69xplwCJILDFhE5hsiCCUv8pq
	 zv8j8F+V/DgEG+CNf+7BIjcxxHRT3FC6BNBN2qQ9K7StlLbmnh9MZcI35Zn16ORwvyw3g
	 vGEwnY42y9trEXA5Sbuv9EkyeOTQM1/tlOtAgV9+kzgmwivhNerRZVdXNyuMNxnkq0RtY
	 nmIndcObediZ4Li2/SWiLr6B00qgqXN7HFd5bTnKrlQX+2eeGZYwPi5WQ5qCnuBDa8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVu+8cue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6881E606A336
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVu+8cue
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1A641F0092B;
	Wed,  9 Dec 2026 07:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801065;
	bh=efLLLrXmRpfJFQzTNGqnxNu6utNjGadUHG0cxcD9V3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RVu+8cuet4D/AUwkEQs5o3TM2b+vvTDFgEwiasW7bnLVnr9yDkPqn3C8mjsWkhRoz
	 8iD3eofEHutJY+0uEH4qNNEuQ66UpFtEl2j35oB5OCdjV1TnqUcq4tawuNYuDxdqqF
	 4Ci2MoLWD+F0Lrt6HkADGl78oxdY53Ics/P2QpqBehDX2KVtRHKTKZcVgeH9qq5A4X
	 uJEgd8YTYT7ojOlN+r9EN8fW/hN2iCod5y5h+2O//CUFzRVRmEUlT25VMQYxTbPMTE
	 qauj6td6MPR1+p0+lzWbrvnPmdB8EOnYchf4aH3gMJ1h1WW2vnoi+r9gKqzN4Gkmjv
	 4EIVPPcNSMhBw==
Message-ID: <sashiko-outbox-258228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v11 11/12] r8152: add TGPHY register access for
 RTL8157 and RTL8159
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chih Kai Hsu" <hsu.chih.kai@realtek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208072343.2411-12-nic_swsd@realtek.com>
References: <20261208072343.2411-1-nic_swsd@realtek.com>
 <20261208072343.2411-12-nic_swsd@realtek.com>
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
Date: Wed, 09 Dec 2026 07:24:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] r8152: unchecked TGPHY timeouts corrupt auto-incrementing PHY
  SRAM streams
- [Medium] r8152: stuck TGPHY busy bit stalls r8153_phy_status() under
  rtnl_lock
- [Medium] r8152: early return in set_carrier() can leave TX queue
  stopped
--

commit 51e875e25360ac5ff0b542a6348e4e5afe3dcdac
Author: Chih Kai Hsu <hsu.chih.kai@realtek.com>

r8152: add TGPHY register access for RTL8157 and RTL8159

This commit routes PHY register accesses through per-chip phy_read and
phy_write hooks, using the TGPHY command channel for RTL8157 and RTL8159
and propagating errors to selected callers.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 392b7015f4925..510f1947450a2 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> +static int wait_tgphy_cmd_ready(struct r8152 *tp)
> +{
> +	u16 ocp_data;
> +	int ret;
> +
> +	ret =3D read_poll_timeout(ocp_read_word, ocp_data,
> +				test_bit(RTL8152_INACCESSIBLE, &tp->flags) ||
> +				!(ocp_data & TGPHY_CMD_BUSY),
> +				2000, 20000, false, tp,
> +				MCU_TYPE_USB, USB_TGPHY_CMD);
> +
> +	if (ret)
> +		dev_err_ratelimited(&tp->intf->dev, "TGPHY cmd busy timeout\n");
> +
> +	return test_bit(RTL8152_INACCESSIBLE, &tp->flags) ? -ENODEV : ret;
> +}
> +
> +static int rtl_tgphy_access(struct r8152 *tp, u16 addr, u16 *data, bool =
write)
> +{
> +	u16 cmd =3D 0;
> +	int ret;
> +
> +	ret =3D wait_tgphy_cmd_ready(tp);
> +	if (ret < 0)
> +		goto out;

[Severity: Medium]
Can a transient TGPHY busy timeout corrupt auto-incrementing PHY SRAM
streams on RTL8157 and RTL8159?

Unlike the OCP path, where a failed USB control transfer sets
RTL8152_INACCESSIBLE and blocks subsequent writes, wait_tgphy_cmd_ready()
returns -ETIMEDOUT without marking the device inaccessible.
rtl_tgphy_access() drops only that single write, so later writes proceed
once TGPHY_CMD_BUSY clears.

rtl8152_fw_phy_union_apply(), rtl8152_fw_phy_nc_apply(), and the
auto-incrementing SRAM/SRAM2 bursts in r8157_hw_phy_cfg() and
r8159_hw_phy_cfg() write the base address once and stream data words while
ignoring ocp_reg_write() errors.  A dropped address or data write shifts the
remaining firmware or DSP words to the wrong SRAM addresses while still
programming breakpoints.

In addition, rtl8152_apply_firmware() ignores the error returned by
rtl_pre_ram_code(), continues streaming PHY firmware without patch mode or
the patch key set, and still records rtl_fw->version as loaded.

[ ... ]

> @@ -4187,18 +4355,20 @@ static void r8153b_green_en(struct r8152 *tp, boo=
l enable)
> =20
>  static u16 r8153_phy_status(struct r8152 *tp, u16 desired)
>  {
> -	u16 data;
> +	u16 data =3D 0, val;
>  	int i;
> =20
>  	for (i =3D 0; i < 500; i++) {
> -		data =3D ocp_reg_read(tp, OCP_PHY_STATUS);
> -		data &=3D PHY_STAT_MASK;
> -		if (desired) {
> -			if (data =3D=3D desired)
> +		if (!ocp_reg_read(tp, OCP_PHY_STATUS, &val)) {
> +			data =3D val & PHY_STAT_MASK;
> +			if (desired) {
> +				if (data =3D=3D desired)
> +					break;
> +			} else if (data =3D=3D PHY_STAT_LAN_ON ||
> +				   data =3D=3D PHY_STAT_PWRDN ||
> +				   data =3D=3D PHY_STAT_EXT_INIT) {
>  				break;
> -		} else if (data =3D=3D PHY_STAT_LAN_ON || data =3D=3D PHY_STAT_PWRDN ||
> -			   data =3D=3D PHY_STAT_EXT_INIT) {
> -			break;
> +			}
>  		}
> =20
>  		msleep(20);

[Severity: Medium]
As reported by Jakub Kicinski on v7 [1], can a stuck TGPHY_CMD_BUSY bit
stall r8153_phy_status() for ~20 seconds per call and hold rtnl_lock for
over 40 seconds?

When TGPHY_CMD_BUSY stays set while USB transfers still succeed,
ocp_reg_read() spends 20 ms in wait_tgphy_cmd_ready() and returns -ETIMEDOUT
without setting RTL8152_INACCESSIBLE.  r8153_phy_status() then sleeps
another 20 ms and repeats for all 500 iterations.

r8157_init() calls r8153_phy_status() twice synchronously during probe and
reset_resume (~40 s).  r8157_hw_phy_cfg() and r8159_hw_phy_cfg() also call
it twice, hit WARN_ON_ONCE(data !=3D PHY_STAT_LAN_ON), and issue over a
hundred more 20 ms TGPHY timeouts while holding tp->control.

Because rtl8152_open() runs under rtnl_lock and executes or waits on
rtl_hw_phy_work_func_t() via tp->control, global rtnl_lock is held for
~43+ seconds without triggering reset recovery.

[ ... ]

> @@ -7240,8 +7482,13 @@ static void set_carrier(struct r8152 *tp)
>  {
>  	struct net_device *netdev =3D tp->netdev;
>  	struct napi_struct *napi =3D &tp->napi;
> +	int bmsr;
> =20
> -	if (r8152_mdio_read(tp, MII_BMSR) & BMSR_LSTATUS) {
> +	bmsr =3D r8152_mdio_read(tp, MII_BMSR);
> +	if (bmsr < 0)
> +		return;
> +
> +	if (bmsr & BMSR_LSTATUS) {

[Severity: Medium]
Can this early return leave the TX queue stopped with carrier still on?

When INTR_LINK clears while netif_carrier_ok(tp->netdev) is true,
intr_callback() calls netif_stop_queue(tp->netdev), sets RTL8152_LINK_CHG,
and schedules tp->schedule.  rtl_work_func_t() clears RTL8152_LINK_CHG
before calling set_carrier().

If r8152_mdio_read(tp, MII_BMSR) times out here, returning early skips both
netif_carrier_off() and the netif_wake_queue() branch below.  When the next
interrupt URB reports INTR_LINK set again, intr_callback() only checks
!netif_carrier_ok(tp->netdev), which is still false, so it does not re-arm
RTL8152_LINK_CHG.

With tp->tx_queue empty and the TX queue left stopped while carrier is on,
transmit traffic stalls until dev_watchdog() fires rtl8152_tx_timeout() and
triggers a USB device reset.

[1] https://lore.kernel.org/r/20261021005213.1255035-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208072343.2411=
-1-nic_swsd@realtek.com?part=3D11
