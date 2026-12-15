Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354696;
	b=SH9kS1YhoM7D/L2hDeXayA3XuT/3lUxU1O+BPWP5EZWzQ05mUfXPUokV39ZAlwDzAOLq
	 iQRN7hqQ1WQ/z0LHRYgWrvhBBWeCvLbehIoZvy7M+0wefrEjUGS9jIVizMvQKuBLQx/C6
	 URQuC2PJwcb2VaFUzPawU8a2oeHAhoLC/ReUStFbsFtoMcImFl4xCpL59r6g7E0F/zarn
	 Lie+4yrcb6RLRr34nEavL5SQfy0yZpN3v8eEI/ki/L4kW2VQojtfWiOZJF/Jm6FpWg8Hg
	 K+7g7+kNjocK5UHF8vZUlyPZH1MvAe3UxOPfA1gYvfFcApEknDSWJkkExetkSMtfdKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LBrjg6r3UvLFjjb8LpCLt84TB3PObkG68+k61sq0uMs=;
	b=BXcnUOM3OGZbIEyQTzNe0flVqWJn86t+eHh1HzkA1ekGKO9Z+HF6rX28M5+pvjm5GJz1
	 UB0PTeW/Hm6tdVJj+Cv9/Exo0ht8HCS84AEemcagUqmLyfDoStp1zj8bxRl8fpA0AxAxi
	 ZvJRdd/NX+zXCCoaQkRPTUSeghQsjO4zKiPECH5iiJ7GMUKfUmCXcqDlbGlluWmyn90De
	 tsInz8D/m2Sjqkg4qI9nM7WClEH3s5shaFCI6i5qmcKJSi35f8ZR8wcZTWbUHfcyLGZkz
	 SwIa0LFKAQVF79QrschMFR4KcNHX981SSn8z7maYgUM+jDiukEKDfcvpOK5jGKuZ3UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m48GxJzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6963A606A32C
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m48GxJzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1AF31F01564;
	Tue, 15 Dec 2026 17:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354696;
	bh=LBrjg6r3UvLFjjb8LpCLt84TB3PObkG68+k61sq0uMs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m48GxJzSVTsd49s0leiz319LojuHB1PtzEtziKpv8C9yXKanxPdnBX22ndx67kFZm
	 BONS8UO7UyZ1SyhmFPplqQUvvU2pMZSAOXXdOFPRagMDDlZ7+9XJAmGIQB4WmysFpb
	 gP0dxWtTuKDOZT7dnzY1EjMB8y3T7tUmU64fFXoZlSZA79Uj6ZZKAoKooZtCh3wdDA
	 inak8Y3Gafl6Rn1yEgWcn613snOCJB4N2wLQ8FdZkq52ZYpz9HNlU8pUkEiwtAxATv
	 qz0UVHwZKp4g+g2KiTU0u39YK9R7rZw6b1k/8f99ho1+sVhhaWTKC8vsU/tnRNOy/E
	 cuik3tSJdBtxA==
Message-ID: <sashiko-outbox-271137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 2/3] net: usb: ax88179: Add PTP
 Implementation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214-ptp-v3-2-6c4e3f343c31@birger-koblitz.de>
References: <20261214-ptp-v3-0-6c4e3f343c31@birger-koblitz.de>
 <20261214-ptp-v3-2-6c4e3f343c31@birger-koblitz.de>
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
Date: Tue, 15 Dec 2026 17:11:35 +0000

Thank you for your contribution! Sashiko AI review found 27 potential
issues to consider:
- [High] net: usb: ax88179: leaked TX SKBs and drained timestamps in
  match_ptp_ts()
- [Medium] net: usb: ax88179: wrong msgtype check and TWO_STEP filter in
  match_ptp_ts()
- [Medium] net: usb: ax88179: hwtstamp ops claim HWTSTAMP_FILTER_ALL
  despite PTP filter
- [Medium] net: usb: ax88179: ax88179a_ptp_register() fails to exclude
  AX88772D chips
- [Medium] net: usb: ax88179: ax88179a_ptp_register() unconditionally
  strips SG and TSO
- [Medium] net: usb: ax88179: ax88179a_ptp_register() returns 0 when PTP
  is disabled
- [Medium] net: usb: ax88179: broken CONFIG_PTP_1588_CLOCK=3Dn handling in
  ptp_register()
- [Medium] net: usb: ax88179: ep4_buf leak on usb_alloc_urb() failure in
  ptp_register()
- [Medium] net: usb: ax88179: ax88179a_ptp_unregister() leaks ep4_buf on
  every unbind
- [Medium] net: usb: ax88179: ignored USB write errors and timeout in
  ptp_config()
- [Medium] net: usb: ax88179: hwtstamp tx_tstamp/rx_tstamp flags ignored
  by driver
- [Medium] net: usb: ax88179: short URB stops polling in
  ax88279_read_ts_complete()
- [Medium] net: usb: ax88179: unthrottled URB resubmit in
  ax88279_read_ts_complete()
- [Medium] net: usb: ax88179: unchecked ptp_info_buf wraparound drops TX
  timestamps
- [Medium] net: usb: ax88179: ax88179a_ptp_read_ts() detaches netdev on
  any error
- [Medium] net: usb: ax88179: unmasked upper 16 bits in AX88279 48-bit
  clock reads
- [Medium] net: usb: ax88179: unchecked short USB reads in PTP clock and
  PPS helpers
- [Medium] net: usb: ax88179: unlocked clock RMW race in
  ax88179a_ptp_adjtime()
- [Medium] net: usb: ax88179: clock underflow and unmasked read in
  ax88179a_ptp_adjtime()
- [Medium] net: usb: ax88179: ptp_config() resets addend register,
  wiping adjfine()
- [Low] net: usb: ax88179: open-coded scaled_ppm math in
  ax88179a_ptp_adjfine()
- [Low] net: usb: ax88179: unused variable ptp_data in
  ax88179a_ptp_config()
- [Low] net: usb: ax88179: unused urb/ctrlreq on AX88179A and dead PTP
  fields
- [Low] net: usb: ax88179: oversized wLength in ax88179a_ptp_read_ts()
- [Low] net: usb: ax88179: redundant write to ax179_data after
  ptp_clock_register()
- [Low] net: usb: ax88179: missing EP4 bulk-IN validation in
  ax88179a_ptp_register()
- [Low] net: usb: ax88179: ax88179a_process_rx_ts() omits 16-bit mask on
  timestamp_h
--

commit 9addeff958e14721303cd82707a4a2257ec94328
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Add PTP Implementation

This commit adds PTP hardware clock and TX/RX hardware timestamping support
for ASIX AX88179A and AX88279 USB Ethernet adapters.

> diff --git a/drivers/net/usb/ax88179a_ptp.c b/drivers/net/usb/ax88179a_pt=
p.c
> new file mode 100644
> index 0000000000000..27f0cf6811774
> --- /dev/null
> +++ b/drivers/net/usb/ax88179a_ptp.c

[ ... ]

> +static int ax88279_ptp_clk_read(struct usbnet *dev, u16 offset, u16 len,=
 void *data)
> +{
> +	int ret;
> +
> +	ret =3D ax88179_read_cmd(dev, AX_PTP_CLK, 0x0002, offset, len, data);
> +	if (ret < 0)
> +		return ret;
> +
> +	return 0;
> +}

[Severity: Medium]
Can a short USB control read slip past this check?  ax88179_read_cmd() retu=
rns
the number of bytes actually transferred, so 0 <=3D ret < len is silently t=
urned
into 0 here.

The same ret < 0 check is used in ax88179a_ptp_adjtime(),
ax88179a_ptp_gettime64(), ax88179a_ptp_pps_ctrl(), ax88279_ptp_pps_ctrl(),
ax88179a_ptp_config(), and ax88279_ptp_config().  A short read leaves unread
bytes zeroed, causing truncated timestamps or corrupted values to be written
back during read-modify-write sequences.  Verifying ret !=3D expected_len a=
nd
returning -EIO (or -ENODATA) would catch short transfers.

[ ... ]

> +void ax88179a_process_rx_ts(struct sk_buff *skb, u64 timestamp_l, u64 ti=
mestamp_h)
> +{
> +	struct skb_shared_hwtstamps *shhwtstamps =3D skb_hwtstamps(skb);
> +	u64 time64;
> +
> +	timestamp_h <<=3D 32;
> +	timestamp_h |=3D (timestamp_l >> 32) & 0xFFFFFFFF;
> +	time64 =3D (timestamp_h * NSEC_PER_SEC);
> +	time64 +=3D (timestamp_l & 0xFFFFFFFF);

[Severity: Low]
Should timestamp_h be masked to 16 bits (timestamp_h & 0xFFFF) before shift=
ing
left by 32?  The rest of the driver treats hardware seconds as 48 bits with=
 a
16-bit sec_h field, so any non-zero bits in [31:16] of the second 64-bit RX
metadata word would overflow the multiplication by NSEC_PER_SEC and corrupt
the RX timestamp.

[ ... ]

> +static int ax88179a_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_=
ppm)
> +{
> +	long ppb =3D scaled_ppm_to_ppb(scaled_ppm);

[ ... ]

> +	if (ppb < 0) {
> +		neg_adj =3D true;
> +		ppb =3D -ppb;
> +	}
> +
> +	adjust_val =3D AX88179A_BASE_ADDEND;
> +	adjust_val *=3D ppb;
> +	adjust_val =3D div_u64(adjust_val, NSEC_PER_SEC);
> +
> +	if (neg_adj)
> +		new_addend_val =3D (u32)(AX88179A_BASE_ADDEND - adjust_val);
> +	else
> +		new_addend_val =3D (u32)(AX88179A_BASE_ADDEND + adjust_val);

[Severity: Low]
Could this use adjust_by_scaled_ppm(AX88179A_BASE_ADDEND, scaled_ppm) inste=
ad
of open-coding the calculation via scaled_ppm_to_ppb()?  The standard helper
avoids duplicating the math and preserves sub-ppb fractional precision.

[ ... ]

> +	nsec =3D get_unaligned_le32(timestamp);
> +	sec =3D get_unaligned_le64(&timestamp[4]);
> +	if (delta < 0)
> +		delta_is_neg =3D true;
> +	d =3D abs(delta);
> +
> +	d_sec =3D div_u64_rem(d, NSEC_PER_SEC, &d_nsec);
> +	if (delta_is_neg) {
> +		if (d_nsec > nsec) {
> +			nsec +=3D NSEC_PER_SEC;
> +			sec -=3D 1;
> +		}
> +		nsec -=3D d_nsec;
> +		sec -=3D d_sec;
> +	} else {
> +		nsec +=3D d_nsec;
> +		if (nsec >=3D NSEC_PER_SEC) {
> +			sec +=3D 1;
> +			nsec -=3D NSEC_PER_SEC;
> +		}
> +		sec +=3D d_sec;
> +	}

[Severity: Medium]
Can sec underflow here or abs(delta) hit signed overflow?  Because
ptp_clock_adjtime() validates ts2 + ts without an exclusive clock lock, a
concurrent clock_settime() lowering the clock (or a short USB read leaving
timestamp zeroed) can make sec < d_sec, wrapping unsigned u64 sec to near
2^48 - 1 seconds.

If delta is S64_MIN, abs(delta) also invokes signed negation UB; computing
delta < 0 ? -(u64)delta : (u64)delta avoids that.  In addition, nsec is nev=
er
checked against NSEC_PER_SEC, so an out-of-range hardware value can overflow
u32 on nsec +=3D d_nsec or expose a denormalized tv_nsec in
ax88179a_ptp_gettime64().

[ ... ]

> +	if (ax179_data->chip_version =3D=3D AX_VERSION_AX88279)
> +		ret =3D ax88279_ptp_clk_write(ax88179a_ptp->dev, AX88179A_PTP_SET_80B_=
LCK,
> +					    AX_PTP_DATA_LEN, timestamp);
> +	else
> +		ret =3D ax88179_write_cmd(ax88179a_ptp->dev, AX_PTP_OP, AX_SET_LOCAL_C=
LOCK, 0,
> +					AX_SET_LOCAL_CLOCK_SIZE, &timestamp);

[Severity: Medium]
Does anything serialize this read-modify-write against concurrent
ax88179a_ptp_settime64() or ax88179a_ptp_adjtime() calls?  get_posix_clock()
only holds down_read(&clk->rwsem), so multiple PHC operations run in parall=
el
across slow USB control transfers:

CPU0                              CPU1
ax88179a_ptp_adjtime(delta)
  read clock -> T0
                                  ax88179a_ptp_settime64(T_new)
                                    write clock =3D T_new
  write clock =3D T0 + delta        <-- clobbers T_new

Similarly, ax88179a_ptp_adjfine(), ptp_config(), and pps_ctrl() access PTP
registers without shared serialization.  Protecting these operations with a
mutex in struct ax88179a_ptp (kept unlocked around ptp_clock_unregister())
would prevent lost updates and the TOCTOU underflow window.

[ ... ]

> +static int ax88179a_ptp_gettime64(struct ptp_clock_info *ptp,
> +				  struct timespec64 *ts)
> +{

[ ... ]

> +	nsec =3D get_unaligned_le32(timestamp);
> +	sec =3D get_unaligned_le64(&timestamp[4]);
> +	ts->tv_nsec =3D nsec;
> +	ts->tv_sec =3D sec;

[Severity: Medium]
Does reading 12 bytes on AX88279 into timestamp[] corrupt sec if bytes 10..=
11
contain non-zero hardware bits?  The write paths clear the last two bytes
because only 48 bits hold seconds, so both ax88179a_ptp_gettime64() and
ax88179a_ptp_adjtime() should mask sec with GENMASK_ULL(47, 0) (or zero
bytes 10..11 before decoding).

[ ... ]

> +static int match_ptp_ts(struct ax88179a_ptp *ptp, struct ptp_header *ptp=
_hdr,
> +			struct sk_buff *skb, int type)
> +{

[ ... ]

> +		if (ptp_info->sequence_id =3D=3D sequence_id &&
> +		    (ptp_hdr->tsmt & 0xf) =3D=3D ptp_info->msg_type) {
> +			struct skb_shared_hwtstamps shhwtstamps;
> +			u64 timestamp_h, timestamp_l;
> +			u8 msgtype;
> +			u64 time64;
> +
> +			timestamp_l =3D ptp_info->nsec;
> +			timestamp_h =3D ptp_info->sec;
> +			time64 =3D timestamp_h * NSEC_PER_SEC;
> +			time64 +=3D timestamp_l & 0xFFFFFFFF;
> +			memset(&shhwtstamps, 0, sizeof(shhwtstamps));
> +			shhwtstamps.hwtstamp =3D ns_to_ktime(time64);
> +
> +			msgtype =3D ptp_get_msgtype(ptp_hdr, type);
> +			if (ptp_hdr->flag_field[0] & 0x2 || (msgtype !=3D 0 && msgtype !=3D 3=
))
> +				skb_tstamp_tx(skb, &shhwtstamps);
> +			found =3D true;
> +		}
> +		ptp->ptp_info_buf_tail++;
> +		ptp->ptp_info_buf_tail %=3D AX88179A_PTP_INFO_BUF_SIZE;
> +	}

[Severity: Medium]
Should the comparison use ptp_get_msgtype(ptp_hdr, type) instead of
ptp_hdr->tsmt & 0xf?  For PTPv1 frames, ptp_get_msgtype() reads hdr->contro=
l,
so matching tsmt & 0xf fails on PTPv1 packets.

Also, why is skb_tstamp_tx() gated on ptp_hdr->flag_field[0] & 0x2 for Sync
and Pdelay_Resp frames?  ax88179a_hwtstamp_set() only supports HWTSTAMP_TX_=
ON
(not one-step modes), so skipping frames without the PTPv2 two-step flag
silently drops requested TX timestamps on those packets (and checks an
unrelated byte on PTPv1 Sync frames).

> +static void ax88279_process_tx_ts(struct work_struct *work)
> +{
> +	struct ptp_header *ptp_hdr;
> +	struct sk_buff *skb, *tmp;
> +	struct ax88179a_ptp *ptp;
> +	unsigned long flags;
> +	int type;
> +
> +	ptp =3D container_of(work, struct ax88179a_ptp, process_ptp_info_buf);
> +
> +	spin_lock_irqsave(&ptp->tx_skbs.lock, flags);
> +	skb_queue_walk_safe(&ptp->tx_skbs, skb, tmp) {
> +		type =3D ptp_classify_raw(skb);
> +		if (type !=3D PTP_CLASS_NONE) {
> +			ptp_hdr =3D ptp_parse_header(skb, type);
> +			if (ptp_hdr)
> +				match_ptp_ts(ptp, ptp_hdr, skb, type);
> +		}
> +	}
> +	spin_unlock_irqrestore(&ptp->tx_skbs.lock, flags);
> +}

[Severity: High]
Does ignoring the return value of match_ptp_ts() leak matched SKBs in
ptp->tx_skbs and drain queued timestamps for later packets?

skb_tstamp_tx() does not unlink or free the original SKB, so matched SKBs s=
tay
at the head of ptp->tx_skbs until aged out.  When a second PTP packet is se=
nt
within AX88179A_PTP_TIMEOUT, ax88279_process_tx_ts() visits the stale first
SKB first, and match_ptp_ts() unconditionally advances ptp_info_buf_tail on
every non-matching entry until tail =3D=3D head, permanently discarding the=
 new
timestamps intended for subsequent SKBs.  Even after unlinking matched SKBs,
any earlier unmatched SKB at the head of tx_skbs will still drain the entire
ring.

Retaining matched SKBs also repeatedly re-runs ptp_classify_raw() (a BPF
program) and skb_tstamp_tx() under nested IRQ-disabled spinlocks, and
ax88279_read_ts_complete() schedules this work even when zero valid entries
arrived.

> +static void ax88279_read_ts_complete(struct urb *urb)
> +{

[ ... ]

> +	if (urb->actual_length < AX88279_PTP_EP4_SIZE)
> +		return;

[Severity: Medium]
Does returning here permanently stop AX88279 TX timestamp polling?  This ea=
rly
return bypasses the out: label and ptp->ptp_read_ts(dev), which is the only
resubmission path once link is up, so a single short bulk IN transfer halts
all subsequent TX timestamps until the link flaps.

[ ... ]

> +			ptp->ptp_info_buf_head++;
> +			ptp->ptp_info_buf_head %=3D AX88179A_PTP_INFO_BUF_SIZE;
> +		}
> +	}
> +	spin_unlock_irqrestore(&ptp->ptp_info_buf_lock, flags);

[Severity: Medium]
Can ptp_info_buf_head wrap around onto ptp_info_buf_tail and silently drop
all buffered TX timestamps?  Both ax88279_read_ts_complete() and
ax88179a_ptp_read_ts() advance head without checking for a full ring, so on=
ce
256 entries accumulate before process_ptp_info_buf drains them, tail =3D=3D=
 head
makes match_ptp_ts() treat the full buffer as empty.

> +	schedule_work(&ptp->process_ptp_info_buf);
> +out:
> +	switch (status) {
> +	case 0: /* success */
> +		break;
> +	case -ECONNRESET:
> +	case -ENOENT:		/* urb killed */
> +	case -ESHUTDOWN:	/* hardware gone */
> +		netif_info(dev, ifdown, dev->net,
> +			   "PTP Timestamp URB error, code %d\n", status);
> +		return;
> +	default:
> +		netdev_info(dev->net, "PTP Timestamp URB status %d\n", status);
> +		break;
> +	}
> +	ptp->ptp_read_ts(dev);
> +}

[Severity: Medium]
Can persistent USB errors such as -EPIPE, -EPROTO, -ETIME, or -EILSEQ trigg=
er
an unthrottled URB resubmission storm and log flood here?  Unlike usbnet's
rx_complete(), the default branch logs an unratelimited netdev_info() and
immediately resubmits the bulk URB without halt recovery or backoff.

Also, schedule_work(&ptp->process_ptp_info_buf) is called unconditionally e=
ven
when none of the slots had AX179A_PTP_INFO_STATUS set, unlike
ax88179a_ptp_read_ts() which checks if (count).

[ ... ]

> +static int ax88179a_ptp_read_ts(struct usbnet *dev)
> +{

[ ... ]

> +	memset(ptp->ep4_buf, 0, AX88279_PTP_EP4_SIZE);
> +	ret =3D ax88179_read_cmd(dev, AX_PTP_TIMESTAMP_REQ, 0, 0, AX88279_PTP_E=
P4_SIZE, ptp->ep4_buf);

[Severity: Low]
Should this request sizeof(struct ptp_info_179a) * AX88179A_PTP_QUEUE_SIZE
(60 bytes) instead of AX88279_PTP_EP4_SIZE (131 bytes)?  ax88179a_ptp_confi=
g()
programs AX88179A_PTP_MEM_SEG_SIZE to 60 bytes and this function only parses
60 bytes, so passing the AX88279 bulk size allocates a larger bounce buffer
and requests 71 extra bytes beyond the configured segment.

> +	if (ret < 0) {
> +		netdev_err(dev->net, "Error submitting PTP control message: status=3D%=
d", ret);
> +		netif_device_detach(dev->net);
> +		return ret;
> +	}

[Severity: Medium]
Does calling netif_device_detach() on any negative error permanently brick
the network interface on a single transient USB control failure (such as
-ETIMEDOUT or -EPROTO)?  ax88279_ptp_read_ts() restricts
netif_device_detach() to ret =3D=3D -ENODEV, and nothing in ax88179 re-atta=
ches
the device without a replug or resume.

[ ... ]

> +static int ax88179a_ptp_config(struct usbnet *dev, int speed)
> +{
> +	struct ax88179_data *ax179_data =3D dev->driver_priv;
> +	u32 new_addend_val =3D AX88179A_BASE_ADDEND;
> +	struct ax88179a_ptp *ptp_data;

[ ... ]

> +	if (!ax179_data->ptp)
> +		return -EOPNOTSUPP;
> +	ptp_data =3D ax179_data->ptp;

[Severity: Low]
ptp_data is assigned here and never read, which triggers a
-Wunused-but-set-variable warning under W=3D1 builds.

> +	ret =3D ax88179a_ptp_pps_ctrl(dev, true);
> +	if (ret < 0)
> +		return ret;
> +
> +	ax88179_write_u32(dev, AX_PTP_OP, AX_SET_ADDEND, 0, new_addend_val);

[Severity: Medium]
Does programming AX88179A_BASE_ADDEND here (and in ax88279_ptp_config()) wi=
pe
out any frequency adjustment previously applied via ax88179a_ptp_adjfine()?
When link comes up or flaps, ptp_config() silently resets the hardware timer
rate back to nominal while userspace PTP daemons assume the dialed frequency
is still active.  Caching the active addend in struct ax88179a_ptp and
writing that cached value in ptp_config() would preserve it.

[ ... ]

> +	do {
> +		ax88179_write_u8(dev, AX_PTP_CMD, AX88179A_PTP_MEM_SEG_SET, 0, 0);
> +		ret =3D ax88179_read_cmd(dev, AX_PTP_CMD, AX88179A_PTP_MEM_SEG_STATUS,
> +				       0, 1, &reg8);
> +		if (ret < 0)
> +			return ret;
> +		reg8 &=3D AX_PTP_MEM_SEG_MASK;
> +
> +		if (timeout++ > 5)
> +			break;
> +	} while (reg8 !=3D AX_PTP_MEM_SEG_0);

[Severity: Medium]
Should this loop return -ETIMEDOUT if it breaks out without seeing
AX_PTP_MEM_SEG_0?  Both ax88179a_ptp_config() and ax88279_ptp_config() also
ignore the return values of most USB register writes (including
ax88279_ptp_pps_ctrl()), returning 0 even when PTP hardware setup only
partially succeeded.

[ ... ]

> +int ax88179a_hwtstamp_set(struct net_device *net,
> +			  struct kernel_hwtstamp_config *config,
> +			  struct netlink_ext_ack *extack)
> +{
> +	struct ax88179_data *ax179_data =3D netdev2data(net);
> +	struct ax88179a_ptp *ptp_data =3D ax179_data->ptp;
> +
> +	if (!ax179_data->ptp)
> +		return -EOPNOTSUPP;
> +
> +	switch (config->tx_type) {
> +	case HWTSTAMP_TX_OFF:
> +		/* Cannot disable rx/tx timestamping separately.
> +		 * Do nothing here.
> +		 */
> +		ptp_data->tx_tstamp =3D false;
> +		break;

[Severity: Medium]
Are ptp_data->tx_tstamp and ptp_data->rx_tstamp ever consulted outside
ax88179a_hwtstamp_get()?  Neither ptp_config() nor the RX/TX datapaths check
these flags, so hardware timestamping stays enabled and delivers timestamps
even when userspace disables it via SIOCSHWTSTAMP or before it is ever
enabled.

> +	if (config->rx_filter =3D=3D HWTSTAMP_FILTER_NONE) {
> +		/* Couldn't disable rx/tx timestamping separately.
> +		 * Do nothing here.
> +		 */
> +		ptp_data->rx_tstamp =3D false;
> +	} else {
> +		ptp_data->rx_tstamp =3D true;
> +		/* TS is set for all frame types, not only those requested */
> +		config->rx_filter =3D HWTSTAMP_FILTER_ALL;
> +	}

[Severity: Medium]
Does reporting HWTSTAMP_FILTER_ALL here (and in ax88179a_hwtstamp_get())
violate the hardware timestamping UAPI contract?  ax88179a_ptp_config() sets
AX_PTP_RX_FILTER_GENERAL_MSG and ax88279_ptp_config() configures
AX_PTP_RX_CTRL0_DEFAULT to parse only PTP event frames, not all incoming
packets.  Unsupported filters such as HWTSTAMP_FILTER_ALL or
HWTSTAMP_FILTER_NTP_ALL should return -ERANGE instead of being accepted as
HWTSTAMP_FILTER_ALL.

[ ... ]

> +	switch (ax179_data->chip_version) {
> +	case AX_VERSION_AX88279:
> +		ax88179a_ptp->urb =3D usb_alloc_urb(0, GFP_KERNEL);
> +		if (!ax88179a_ptp->urb) {
> +			ret =3D -ENOMEM;
> +			goto err;
> +		}
> +		ax88179a_ptp->pps_ctrl =3D ax88279_ptp_pps_ctrl;
> +		ax88179a_ptp->ptp_config =3D ax88279_ptp_config;
> +		ax88179a_ptp->ptp_read_ts =3D ax88279_ptp_read_ts;
> +		netdev_info(dev->net, "PTP enabled on AX88279\n");
> +		break;

[Severity: Low]
Should AX_VERSION_AX88279 validate that bulk-IN endpoint 4 exists (for
example via usb_check_bulk_endpoints() or usb_pipe_type_check()) before
registering PTP?  usbnet_get_endpoints() only locates the first bulk-IN/OUT
pair, so a non-conforming USB descriptor without bulk-IN endpoint 4 will
trigger a usb_submit_urb() warning and runtime submission failure instead of
disabling PTP at probe time.

> +	case AX_VERSION_AX88179A:

[Severity: Medium]
Does this case mistakenly match AX88772D/E chips?  AX88772D reports
chip_version =3D=3D AX_VERSION_AX88179A and is distinguished only by
ax179_data->is_ax88772d, so without checking is_ax88772d this probes
AX88179A-specific PTP registers and can strip SG/TSO on AX88772D devices.

> +		ax88179a_ptp->urb =3D usb_alloc_urb(0, GFP_KERNEL);
> +		if (!ax88179a_ptp->urb) {
> +			ret =3D -ENOMEM;
> +			goto err;
> +		}
> +		ax88179a_ptp->ctrlreq =3D kzalloc_obj(*ax179_data->ptp->ctrlreq);
> +		if (!ax88179a_ptp->ctrlreq) {
> +			ret =3D -ENOMEM;
> +			goto no_ctrlreq;
> +		}

[Severity: Low]
Are urb and ctrlreq ever used on AX_VERSION_AX88179A?  ax88179a_ptp_read_ts=
()
reads timestamps synchronously via ax88179_read_cmd(), so both allocations
appear unused on AX88179A.

There are also a few minor dead items in this patch: struct ax_ptp_func
*ptp_func in ax88179a_ptp.h references an undefined type,
ktime_sub_ns(ns_to_ktime(time64), 0) is a no-op, two netdev_err() strings
lack trailing newlines, AX88279_PTP_{RX,TX}_CTRL0 duplicate
AX_PTP_{RX,TX}_CTRL0, and the commit message mentions a "delayed work" and
"AX279A/AX88279A" instead of a plain work_struct and AX88279.

[ ... ]

> +		// PTP excludes TSO and SG on AX88179A
> +		dev->net->features &=3D ~(NETIF_F_SG | NETIF_F_TSO);
> +		dev->net->hw_features &=3D ~(NETIF_F_SG | NETIF_F_TSO);
> +		dev->net->vlan_features &=3D ~(NETIF_F_SG | NETIF_F_TSO);

[Severity: Medium]
Should NETIF_F_SG and NETIF_F_TSO really be stripped unconditionally at
registration time on every AX88179A v3+ adapter?  This permanently disables
16 KB TSO and scatter-gather offloads for normal non-PTP traffic (and blocks
re-enabling them via ethtool -K) even when hardware timestamping is never
used, and the regression is not mentioned in the commit message.

[ ... ]

> +	ax88179a_ptp->ptp_ci =3D ax88179a_ptp_clock;
> +	ax88179a_ptp->ptp_clock =3D ptp_clock_register(&ax88179a_ptp->ptp_ci, &=
dev->udev->dev);
> +
> +	if (!ax88179a_ptp->ptp_clock || IS_ERR(ax88179a_ptp->ptp_clock)) {
> +		dev_err(&dev->udev->dev, "ptp_clock_register failed\n");
> +		ret =3D PTR_ERR(ax88179a_ptp->ptp_clock);
> +		goto no_dev;
> +	}

[Severity: Medium]
What happens here when CONFIG_PTP_1588_CLOCK is disabled?  Because Kconfig
uses depends on PTP_1588_CLOCK_OPTIONAL, the stub ptp_clock_register()
returns NULL, so PTR_ERR(NULL) sets ret to 0: this logs a spurious dev_err(=
),
tears down ax179_data->ptp to NULL, and returns 0, causing callers that che=
ck
ret < 0 to leave hardware EP4 PTP mode enabled.

> +	ax88179a_ptp->phc_index =3D ptp_clock_index(ax88179a_ptp->ptp_clock);

[Severity: Medium]
Should ax88179a_ptp_register() handle CONFIG_PTP_1588_CLOCK=3Dn cleanly
(without running USB version probing, stripping SG/TSO, logging an error, a=
nd
returning 0 after freeing ptp)?

Also, struct ax88179a_ptp declares phc_index as unsigned int even though
ptp_clock_index() returns signed int (-1 on error), and the earlier
goto no_dev jumps on AX88179A version failure OR NETIF_F_SG | NETIF_F_TSO
back into netdev features even though they were never cleared on those path=
s.

> +	ax88179a_ptp->ax179_data =3D ax179_data;

[Severity: Low]
Is this duplicate assignment needed after ptp_clock_register()?
ax88179a_ptp->ax179_data was already initialized earlier in the function, a=
nd
writing it again after publishing the PTP clock creates a data race with
concurrent PHC callbacks reading ax88179a_ptp->ax179_data.

[ ... ]

> +no_mem:
> +	kfree(ax88179a_ptp->ep4_buf);
> +err:
> +	kfree(ax88179a_ptp);
> +	ax179_data->ptp =3D NULL;
> +	return ret;

[Severity: Medium]
Do the usb_alloc_urb() failure paths in both AX_VERSION_AX88279 and
AX_VERSION_AX88179A leak ax88179a_ptp->ep4_buf?  They jump directly to err:,
skipping kfree(ax88179a_ptp->ep4_buf) at no_mem:.

[ ... ]

> +	usb_free_urb(ax88179a_ptp->urb);
> +	skb_queue_purge(&ax88179a_ptp->tx_skbs);
> +
> +	kfree(ax179_data->ptp);
> +	ax179_data->ptp =3D NULL;
> +}

[Severity: Medium]
Does ax88179a_ptp_unregister() leak ax88179a_ptp->ep4_buf on every unbind?
ep4_buf is allocated in ax88179a_ptp_register(), but kfree(ax88179a_ptp->ep=
4_buf)
is never called before freeing ax179_data->ptp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-ptp-v3-0-6=
c4e3f343c31@birger-koblitz.de?part=3D2
