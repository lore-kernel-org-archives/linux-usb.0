Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625173;
	b=vjN82NOo3Dqhen2rQQiAnYq0Gt8k0ZIM33ZnlZ01L8+pf/gslLKDHpbYMj6ysK+KlRYC
	 GA8visraQubeISPl8hu4TuWu43hFeTum1s0tnG8s4C6IkAdoLjwW/ZmsoUox+5FIzHDoD
	 sYWvCFFbQ51wAjckAEyWFX1riXXnd2vrB7mxo6P+liJEBafEdz04f2Q5+kFXWepn4Dz65
	 isLvrICKBqyHItszFMsuXWu9FH3VqPNwMsRXKvFtEjdgKD99OiCOP8gZBQNDMZtyqDkxC
	 tzrlEaWAmiZA7pC2HedXWjP846+NlVXLIFUtUAB/pID5iBZ/vmraEHGIbgko/WB0aGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ph9lo4qStXhyj2LREZrKSFzPTxv8D5w92IO0OwUbhBs=;
	b=iCA84twGscbM4zcSbHFo0N03j1wDED9XigzcGPKiTajEMGAoDgHhsgiGHt6Vwm/xappp
	 M0soeDoH0aRx1HVmQrTyp43oQBcH/mWfOpdI0hfJBkDzZKljKgg2LB6uyba53rGZ+ICv6
	 n6k6X5ekh8QHCrRD0O1LD67sytc/JjNCJqgFV0ZnavOG7d1bad+/WPklVav5QItD/ssZm
	 1up2xVPTHwDtX+kKOZsJzwrxSqHl3DbN5uDFDqH8popDaHsly9YsHulMiDSKTQKnUpeWk
	 rQ/rSdwi4G7SpLh6fd1ifSIHa8r4PvmwNqN+zo3Pf0umRRPqgfPZXjQ+ptBFUyvM1Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFDBGv0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F773606A326
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 06:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFDBGv0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B20E21F00936;
	Mon,  7 Dec 2026 06:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625172;
	bh=Ph9lo4qStXhyj2LREZrKSFzPTxv8D5w92IO0OwUbhBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BFDBGv0qzwNQQ8JRGYkRwQgpoDtMlqXEp1Y5Pcr17jq39m3Eo3xd15pyDUetJfgZy
	 UEtFYssX2M6NpiXpvZMy/AK72Y9dS47M8qdXy3iTEMEuPcwKkscZqKuS3ukcHs0Eld
	 ySdNfCP0zTMuYcA/zz3aoY1HtDkUFfSAe+8rWBckAqHlE3eQhPfPFcuJUnaDr/8f5P
	 GL4yDThgKjsmwuq6lxV94YlSGnvoIwxKBhgQoRG6nH3BgNAR+G+IzNMHj5uWtGCyoL
	 Lz+mUdli0HKR8tJer8QReAAs63sF07SaOOpZyyMNyXqvLyj4/GVpuubk3x7SLy1AXZ
	 Fx2Ru2IBMnVpA==
Message-ID: <sashiko-outbox-253407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 2/3] net: usb: ax88179: Add PTP
 Implementation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206-ptp-v2-2-2b0785e3c0e1@birger-koblitz.de>
References: <20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de>
 <20261206-ptp-v2-2-2b0785e3c0e1@birger-koblitz.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:32:52 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 23 potential
issues to consider:
- [High] net: usb: ax88179: mutex_lock() in atomic
  ax88279_read_ts_complete()
- [High] net: usb: ax88179: unlocked tx_skbs walk in
  ax88279_process_tx_ts()
- [High] net: usb: ax88179: match_ptp_ts() drains timestamps and leaks
  matched SKBs
- [High] net: usb: ax88179: DMA cacheline sharing on embedded ep4_buf in
  ax88179a_ptp
- [Medium] net: usb: ax88179: unchecked ptp_info_buf wraparound drops
  timestamps
- [Medium] net: usb: ax88179: late ptp_clock_unregister() in
  ax88179a_ptp_unregister()
- [Medium] net: usb: ax88179: endianness bugs in 32-bit PTP writes and
  descriptors
- [Medium] net: usb: ax88179: broken CONFIG_PTP_1588_CLOCK=3Dn and ptp_ver
  handling
- [Medium] net: usb: ax88179: SG/TSO not restored on
  ptp_clock_register() failure
- [Medium] net: usb: ax88179: unconditional SG/TSO offload removal on
  AX88179A
- [Medium] net: usb: ax88179: uninitialized ptp_ver in
  ax88179a_ptp_register()
- [Medium] net: usb: ax88179: unzeroed ep4_buf and short read in
  ax88179a_ptp_read_ts()
- [Medium] net: usb: ax88179: detach on transient error in
  ax88179a_ptp_read_ts()
- [Medium] net: usb: ax88179: unthrottled URB resubmit in
  ax88279_read_ts_complete()
- [Medium] net: usb: ax88179: unchecked ptp_info_buf ring overflow drops
  TX timestamps
- [Medium] net: usb: ax88179: unlocked clock RMW race in
  ax88179a_ptp_adjtime()
- [Medium] net: usb: ax88179: unmasked 48-bit seconds and short clock
  reads
- [Medium] net: usb: ax88179: endianness-dependent bitfields in
  ptp_info_279/179a
- [Medium] net: usb: ax88179: ax88279_ptp_config() returns 1 on success,
  ignores errors
- [Medium] net: usb: ax88179: inconsistent tx_tstamp/rx_tstamp updates
  in ptp_config()
- [Medium] net: usb: ax88179: 10 ms AX88179A_PTP_TIMEOUT expires too
  early on HZ=3D100
- [Low] net: usb: ax88179: ax88279_ptp_config() returns 1 on success
- [Low] net: usb: ax88179: dead AX88179A urb/ctrlreq allocations and
  minor cleanups
--

commit 63b34c00850963d5f494b0269a5b18b647037b92
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Add PTP Implementation

This commit adds PTP hardware clock support and RX/TX hardware timestamping
for ASIX AX88179A and AX88279 USB Ethernet adapters.

> diff --git a/drivers/net/usb/ax88179a_ptp.c b/drivers/net/usb/ax88179a_pt=
p.c
> new file mode 100644
> index 0000000000000..8343ed2784f6f
> --- /dev/null
> +++ b/drivers/net/usb/ax88179a_ptp.c
> @@ -0,0 +1,883 @@

[ ... ]

> +static int ax88179a_ptp_adjtime(struct ptp_clock_info *ptp, s64 delta)
> +{
> +	struct ax88179a_ptp *ax88179a_ptp =3D ptp_to_dev(ptp);
> +	u8 timestamp[AX_PTP_DATA_LEN] =3D {0};
> +	struct ax88179_data *ax179_data;
> +	bool delta_is_neg =3D false;
> +	u64 sec, d, d_sec;
> +	u32 d_nsec;
> +	u32 nsec;
> +	int ret;
> +
> +	ax179_data =3D ax88179a_ptp->ax179_data;
> +	if (ax179_data->chip_version =3D=3D AX_VERSION_AX88279)
> +		ret =3D ax88279_ptp_clk_read(ax88179a_ptp->dev, AX88179A_PTP_GET_80B_L=
CK,
> +					   AX_PTP_DATA_LEN, timestamp);
> +	else
> +		ret =3D ax88179_read_cmd(ax88179a_ptp->dev, AX_PTP_OP, AX_GET_LOCAL_CL=
OCK, 0,
> +				       AX_GET_LOCAL_CLOCK_SIZE, timestamp);
> +
> +	if (ret < 0)
> +		return ret;
> +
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
Can concurrent clock_adjtime() and clock_settime() calls race across this
read-modify-write over USB?

get_posix_clock() only takes down_read(&clk->rwsem), and the PTP core does
not serialize adjtime() against settime64() or another adjtime().  Because
the USB control transfers take milliseconds, two threads can interleave:

CPU0                                  CPU1
ax88179a_ptp_adjtime(delta)
  read clock -> T
                                      ax88179a_ptp_settime64(T2)
                                        write clock =3D T2
  write clock =3D T + delta  <-- overwrites T2

A concurrent settime64() that lowers the clock also allows the unsigned
subtraction sec -=3D d_sec (or sec -=3D 1) to underflow near 2^48 seconds.
Separately, abs(delta) overflows signed s64 if delta is S64_MIN.  Serializi=
ng
the PHC clock callbacks with a mutex and handling underflow/S64_MIN would
close both issues.

[ ... ]

> +static int ax88179a_ptp_gettime64(struct ptp_clock_info *ptp,
> +				  struct timespec64 *ts)
> +{
> +	struct ax88179a_ptp *ax88179a_ptp =3D ptp_to_dev(ptp);
> +	u8 timestamp[AX_PTP_DATA_LEN] =3D {0};
> +	struct ax88179_data *ax179_data;
> +	u32 nsec;
> +	u64 sec;
> +	int ret;
> +
> +	ax179_data =3D ax88179a_ptp->ax179_data;
> +	if (ax179_data->chip_version =3D=3D AX_VERSION_AX88279)
> +		ret =3D ax88279_ptp_clk_read(ax88179a_ptp->dev, AX88179A_PTP_GET_80B_L=
CK,
> +					   AX_PTP_DATA_LEN, timestamp);
> +	else
> +		ret =3D ax88179_read_cmd(ax88179a_ptp->dev, AX_PTP_OP, AX_GET_LOCAL_CL=
OCK, 0,
> +				       AX_GET_LOCAL_CLOCK_SIZE, timestamp);
> +	if (ret < 0)
> +		return ret;
> +
> +	nsec =3D get_unaligned_le32(timestamp);
> +	sec =3D get_unaligned_le64(&timestamp[4]);
> +	ts->tv_nsec =3D nsec;
> +	ts->tv_sec =3D sec;

[Severity: Medium]
Can non-zero upper bytes in the 12-byte AX88279 read corrupt ts->tv_sec?

The hardware clock is 80 bits (32-bit nsec + 48-bit sec), and the write pat=
hs
explicitly clear the last two bytes of timestamp[].  On read, however, both
ax88179a_ptp_gettime64() and ax88179a_ptp_adjtime() read AX_PTP_DATA_LEN
(12 bytes) on AX88279 and decode all 64 bits with get_unaligned_le64()
without masking sec to 48 bits.  In addition, ax88279_ptp_clk_read() and the
AX88179A ax88179_read_cmd() calls only check ret < 0, so a short USB control
transfer is silently treated as a valid timestamp.

[ ... ]

> +	mutex_lock(&ptp->ptp_info_buf_mutex);
> +	while (ptp->ptp_info_buf_tail !=3D ptp->ptp_info_buf_head && !found) {
> +		struct ptp_info *ptp_info =3D &ptp->ptp_info_buf[ptp->ptp_info_buf_tai=
l];
> +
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
> +	mutex_unlock(&ptp->ptp_info_buf_mutex);
> +
> +	return !!found;
> +}

[Severity: High]
Does match_ptp_ts() discard valid timestamps for later SKBs when an earlier
SKB does not match?

ax88279_process_tx_ts() ignores the return value of match_ptp_ts() and never
unlinks or frees matched SKBs from ptp->tx_skbs.  When a second packet's
timestamp arrives, ax88279_process_tx_ts() visits the stale first SKB again,
and match_ptp_ts() advances ptp_info_buf_tail all the way to head on
non-matching entries, draining the second packet's timestamp before the walk
reaches it.  Even with matched SKBs unlinked, any earlier SKB whose timesta=
mp
has not arrived yet would still drain ptp_info_buf for all following SKBs.
Also, checking (ptp_hdr->tsmt & 0xf) directly instead of ptp_get_msgtype()
mishandles PTPv1 message types.

> +
> +static void ax88279_process_tx_ts(struct work_struct *work)
> +{
> +	struct ptp_header *ptp_hdr;
> +	struct sk_buff *skb, *tmp;
> +	struct ax88179a_ptp *ptp;
> +	int type;
> +
> +	ptp =3D container_of(work, struct ax88179a_ptp, process_ptp_info_buf);
> +
> +	skb_queue_walk_safe(&ptp->tx_skbs, skb, tmp) {
> +		type =3D ptp_classify_raw(skb);
> +		if (type !=3D PTP_CLASS_NONE) {
> +			ptp_hdr =3D ptp_parse_header(skb, type);
> +			if (ptp_hdr)
> +				match_ptp_ts(ptp, ptp_hdr, skb, type);
> +		}
> +	}
> +}

[Severity: High]
Can this unlocked walk of ptp->tx_skbs race with ax88179a_ptp_age_out_skbs()
and cause a use-after-free?

ax88279_process_tx_ts() iterates ptp->tx_skbs without holding
ptp->tx_skbs.lock or taking an SKB reference, while
ax88179a_ptp_age_out_skbs() concurrently unlinks and frees expired SKBs und=
er
ptp->tx_skbs.lock:

CPU0 (kworker)                        CPU1 (TX path)
ax88279_process_tx_ts()
  skb_queue_walk_safe(&ptp->tx_skbs)
                                      ax88179a_ptp_age_out_skbs()
                                        spin_lock_irqsave(&ptp->tx_skbs.loc=
k)
                                        __skb_unlink(skb, &ptp->tx_skbs)
                                        dev_kfree_skb_any(skb)
                                        spin_unlock_irqrestore(...)
  ptp_classify_raw(skb)  <-- use-after-free

The same race also corrupts tmp->next when the prefetched next SKB is
unlinked and freed.

[ ... ]

> +	// There can only be 2 packets in this buffer
> +	offset =3D (ptp->ep4_buf[AX88279_PTP_EP4_SIZE - 1] & AX_TS_SEG_1) ?
> +			0 : (sizeof(struct ptp_info_279) * AX88179A_PTP_QUEUE_SIZE);
> +
> +	ptp_info =3D (struct ptp_info_279 *)&ptp->ep4_buf[offset];
> +	mutex_lock(&ptp->ptp_info_buf_mutex);

[Severity: High]
Is mutex_lock() safe inside the USB URB completion callback
ax88279_read_ts_complete()?

URB completion callbacks run in atomic context (hardirq or softirq/tasklet),
so acquiring a sleeping mutex triggers a sleeping-in-atomic bug and deadloc=
ks
if it interrupts match_ptp_ts() on the same CPU:

match_ptp_ts()
  mutex_lock(&ptp->ptp_info_buf_mutex)
  <softirq>
    ax88279_read_ts_complete()
      mutex_lock(&ptp->ptp_info_buf_mutex)  <-- deadlock / sleep in atomic

Since ptp_info_buf_mutex only protects the in-memory ring buffer and its
indices, converting it to a spinlock_t with spin_lock_irqsave() would avoid
this.

[ ... ]

> +			ptp->ptp_info_buf_head++;
> +			ptp->ptp_info_buf_head %=3D AX88179A_PTP_INFO_BUF_SIZE;
> +		}
> +	}
> +	mutex_unlock(&ptp->ptp_info_buf_mutex);
> +	schedule_work(&ptp->process_ptp_info_buf);

[Severity: Medium]
What happens if ptp_info_buf_head wraps around and catches up to
ptp_info_buf_tail?

If 256 timestamps accumulate before process_ptp_info_buf drains them, advan=
cing
ptp_info_buf_head without checking for a full ring makes head =3D=3D tail, =
which
match_ptp_ts() treats as an empty ring and silently drops all buffered
timestamps.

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
Can a persistent USB error such as -EPROTO or -EPIPE cause an unbounded URB
resubmission and log storm here?

Any error other than -ECONNRESET, -ENOENT, or -ESHUTDOWN logs an
unratelimited netdev_info() and immediately resubmits the URB with no backo=
ff
or retry limit.  Also, on status =3D=3D 0, urb->actual_length is not checked
against AX88279_PTP_EP4_SIZE before reading byte 130 and parsing 5 entries,
and schedule_work(&ptp->process_ptp_info_buf) is called even when no valid
timestamp entry was present.

> +
> +void ax88179a_ptp_age_out_skbs(struct ax88179a_ptp *ptp)
> +{
> +	struct sk_buff *skb, *tmp;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&ptp->tx_skbs.lock, flags);
> +	skb_queue_walk_safe(&ptp->tx_skbs, skb, tmp) {
> +		if time_after(*(unsigned long *)skb->cb + AX88179A_PTP_TIMEOUT,
> +			      jiffies)
> +			break;
> +		__skb_unlink(skb, &ptp->tx_skbs);
> +		dev_kfree_skb_any(skb);
> +	}
> +	spin_unlock_irqrestore(&ptp->tx_skbs.lock, flags);
> +}

[Severity: Medium]
Is AX88179A_PTP_TIMEOUT (msecs_to_jiffies(10)) too short for USB TX
timestamps, especially on CONFIG_HZ=3D100?

At HZ=3D100, msecs_to_jiffies(10) is 1 jiffy, and because time_after() is
strict, an SKB queued just before a tick is aged out and freed on the very
next tick (< 1 ms later) before its TX timestamp can be read back over USB.
Also, the if statement is missing outer parentheses around time_after(...).

[ ... ]

> +static int ax88179a_ptp_read_ts(struct usbnet *dev)
> +{
> +	struct ax88179_data *ax179_data =3D dev->driver_priv;
> +	struct ax88179a_ptp *ptp =3D ax179_data->ptp;
> +	struct ptp_info_179a *ptp_info;
> +	int count =3D 0;
> +	int ret;
> +
> +	ret =3D ax88179_read_cmd(dev, AX_PTP_TIMESTAMP_REQ, 0, 0, AX88279_PTP_E=
P4_SIZE, ptp->ep4_buf);

[Severity: Medium]
Can a short control read here re-enqueue stale timestamps from previous
transfers?

ax88179a_ptp_config() sets the AX88179A segment size to 60 bytes
(5 * sizeof(struct ptp_info_179a)), whereas this requests
AX88279_PTP_EP4_SIZE (131 bytes) without zeroing ptp->ep4_buf beforehand and
without bounding the loop by the actual byte count ret.  Because
__usbnet_read_cmd() only copies ret bytes, any transfer shorter than 60 byt=
es
leaves old entries with status =3D=3D 1 in ptp->ep4_buf to be queued again.

> +	if (ret < 0) {
> +		netdev_err(dev->net, "Error submitting PTP control message: status=3D%=
d", ret);
> +		netif_device_detach(dev->net);
> +		return ret;
> +	}

[Severity: Medium]
Should netif_device_detach() be restricted to ret =3D=3D -ENODEV here?

Calling netif_device_detach() on any negative error permanently takes the
network interface offline on a single transient USB control failure such as
-ETIMEDOUT or -EPIPE, unlike ax88279_ptp_read_ts() which only detaches on
-ENODEV.

> +
> +	ptp_info =3D (struct ptp_info_179a *)&ptp->ep4_buf;
> +	mutex_lock(&ptp->ptp_info_buf_mutex);
> +	for (int i =3D 0; i < AX88179A_PTP_QUEUE_SIZE; i++) {
> +		if (ptp_info[i].status) {
> +			int j;
> +
> +			j =3D ptp->ptp_info_buf_head;
> +			ptp->ptp_info_buf[j].msg_type =3D ptp_info[i].msg_type;
> +			ptp->ptp_info_buf[j].sequence_id =3D ptp_info[i].sequence_id;
> +			ptp->ptp_info_buf[j].nsec =3D le32_to_cpu(ptp_info[i].nsec);
> +			ptp->ptp_info_buf[j].sec =3D le16_to_cpu(ptp_info[i].sec_h);
> +			ptp->ptp_info_buf[j].sec <<=3D 32;
> +			ptp->ptp_info_buf[j].sec |=3D le32_to_cpu(ptp_info[i].sec_l);
> +			ptp->ptp_info_buf_head++;
> +			ptp->ptp_info_buf_head %=3D AX88179A_PTP_INFO_BUF_SIZE;
> +			count++;
> +		}
> +	}
> +	mutex_unlock(&ptp->ptp_info_buf_mutex);

[Severity: Medium]
Does ax88179a_ptp_read_ts() also overflow ptp_info_buf without checking for=
 a
full ring?

Like ax88279_read_ts_complete(), advancing ptp_info_buf_head unconditionally
can wrap head onto ptp_info_buf_tail under bursty TX timestamp traffic,
causing match_ptp_ts() to see an empty ring and drop all 255 queued entries.

[ ... ]

> +static int ax88179a_ptp_pps_ctrl(struct usbnet *dev, bool enable)
> +{
> +	struct ax88179_data *ax179_data =3D dev->driver_priv;
> +	u32 reg32 =3D 0;
> +	int ret =3D 0;
> +
> +	if (!ax179_data->ptp)
> +		return 0;
> +
> +	ret =3D ax88179_read_cmd(dev, AX88179A_PBUS_REG, 0x1894, 0x000F, 4, &re=
g32);
> +	if (ret < 0)
> +		return ret;
> +
> +	reg32 &=3D ~0x01000000;
> +	if (enable)
> +		reg32 |=3D 0x01000000;
> +
> +	ret =3D ax88179_write_cmd(dev, AX88179A_PBUS_REG, 0x1894, 0x000F, 4, &r=
eg32);
> +
> +	return ret;
> +}

[Severity: Medium]
Does ax88179_write_cmd() write reg32 in the wrong byte order on big-endian
hosts?

ax88179_read_cmd() converts 4-byte reads to CPU endianness via le32_to_cpus=
(),
but ax88179_write_cmd() only byte-swaps size =3D=3D 2 and sends 4-byte buff=
ers
raw:

drivers/net/usb/ax88179_lib.c:ax88179_write_cmd() {
	if (size =3D=3D 2) {
		u16 buf;

		buf =3D *((u16 *)data);
		cpu_to_le16s(&buf);
		ret =3D __ax88179_write_cmd(dev, cmd, value, index,
					  size, &buf);
	} else {
		ret =3D __ax88179_write_cmd(dev, cmd, value, index,
					  size, data);
	}
}

ax88179a_ptp_pps_ctrl(), ax88279_ptp_pps_ctrl(), and the AX_SET_ADDEND write
in ax88179a_ptp_config() all pass a host-endian u32 to 4-byte
ax88179_write_cmd() instead of using ax88179_write_u32(), corrupting those
registers on big-endian systems.

[ ... ]

> +	ptp_data->tx_tstamp =3D true;
> +	ptp_data->rx_tstamp =3D true;
> +
> +	return 0;
> +}

[Severity: Medium]
Should ptp_config() overwrite tx_tstamp and rx_tstamp here, and why does
ax88279_ptp_config() not update them?

On AX88179A, forcing both flags to true on every link-up or speed change
silently clobbers prior HWTSTAMP_TX_OFF / HWTSTAMP_FILTER_NONE settings
configured via ax88179a_hwtstamp_set().  On AX88279, ax88279_ptp_config()
enables hardware timestamping registers without setting tx_tstamp or
rx_tstamp, leaving ax88179a_hwtstamp_get() reporting timestamping as disabl=
ed.

[ ... ]

> +	ret =3D ax88179_read_cmd(dev, AX_ACCESS_MAC, AX_MAC_BFM_CTRL, 1, 1, &re=
g8);
> +	if (ret < 0)
> +		goto out;
> +	reg8 |=3D AX_CS_TRAIL_UDPV4_EN | AX_CS_TRAIL_UDPV6_EN;
> +	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_MAC_BFM_CTRL, 1, 1, &reg8);

[Severity: Low]
Does ax88179_read_cmd() leave ret set to 1 on success?

ax88179_read_cmd() returns the number of bytes transferred (1), and ret is
never cleared to 0 before returning at out:, so ax88279_ptp_config() returns
1 on success instead of 0 while discarding errors from the other register
writes.

[ ... ]

> +out:
> +	return ret;
> +}

[Severity: Medium]
Should ax88279_ptp_config() return 0 on success and propagate USB write
errors?

Because ret only holds the byte count (1) from the single ax88179_read_cmd()
call, ax88279_ptp_config() returns 1 on success rather than 0 (unlike
ax88179a_ptp_config()), so any caller checking if (ptp->ptp_config(...))
treats success as an error.  All USB register writes in ax88279_ptp_config()
and several writes in ax88179a_ptp_config() also discard their return value=
s,
leaving PTP hardware partially configured if a transfer fails.

[ ... ]

> +	case AX_VERSION_AX88179A:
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
Are urb and ctrlreq ever used on AX88179A?

AX88179A reads TX timestamps via synchronous ax88179_read_cmd() in a work
item, so both allocations are unused on this chip.  A few other minor
cleanups in this patch: struct ax88179a_ptp has an unused struct ax_ptp_func
*ptp_func pointing to an undefined type; ax88179a_ptp_adjfine() could use
adjust_by_scaled_ppm() for cleaner code and sub-ppb precision;
ax88179a_ptp->ax179_data is assigned twice in ax88179a_ptp_register();
ax88179a_process_rx_ts() subtracts 0 via ktime_sub_ns(..., 0); the
netdev_err() calls in ax88279_ptp_read_ts() and ax88179a_ptp_read_ts() omit
trailing newlines; AX88279_PTP_RX_CTRL0/AX_PTP_RX_CTRL0 and
AX88279_PTP_TX_CTRL0/AX_PTP_TX_CTRL0 are duplicated in ax88179a_ptp.h; and
the commit message refers to "AX279A" and "a delayed work" while
process_ptp_info_buf is a plain work_struct.

> +		if (ax88179_read_cmd(dev, AX88179A_ACCESS_BL,
> +				     AX88179A_HW_EC_VERSION, 1, 1, &ptp_ver) < 0) {
> +			ret =3D -ENODEV;
> +			goto no_dev;
> +		}
> +		if (ptp_ver < 3) {
> +			netdev_warn(dev->net, "PTP on AX88179A version %d < 3 unsupported\n",
> +				    ptp_ver);
> +			ret =3D -EOPNOTSUPP;
> +			goto no_dev;
> +		}

[Severity: Medium]
Can ptp_ver be read uninitialized here if the USB control transfer returns 0
bytes?

ptp_ver is declared uninitialized on the stack, and __usbnet_read_cmd() only
copies into the caller's buffer when usb_control_msg() returns > 0.  A 0-by=
te
reply passes the < 0 check, branches on an uninitialized stack byte, and lo=
gs
it via netdev_warn()/netdev_info().  Checking ret !=3D 1 (or initializing
ptp_ver) prevents this.

[ ... ]

> +		// PTP excludes TSO and SG on AX88179A
> +		dev->net->features &=3D ~(NETIF_F_SG | NETIF_F_TSO);
> +		dev->net->hw_features &=3D ~(NETIF_F_SG | NETIF_F_TSO);
> +		dev->net->vlan_features &=3D ~(NETIF_F_SG | NETIF_F_TSO);

[Severity: Medium]
Should AX88179A v3+ unconditionally lose 16 KB TSO and scatter-gather
offloads even when PTP timestamping is never enabled?

Clearing NETIF_F_SG and NETIF_F_TSO from features, hw_features, and
vlan_features forces software TCP segmentation and SKB linearization on all
bulk TX traffic and prevents userspace from re-enabling them via ethtool,
even when hardware timestamping is unused or turned off.  This offload
regression is also not mentioned in the commit message.

[ ... ]

> +	ax88179a_ptp->ptp_ci =3D ax88179a_ptp_clock;
> +	ax88179a_ptp->ptp_clock =3D ptp_clock_register(&ax88179a_ptp->ptp_ci, &=
dev->udev->dev);
> +
> +	if (IS_ERR(ax88179a_ptp->ptp_clock)) {
> +		dev_err(&dev->udev->dev, "ptp_clock_register failed\n");
> +		ret =3D PTR_ERR(ax88179a_ptp->ptp_clock);
> +		goto no_dev;
> +	}
> +
> +	ax88179a_ptp->phc_index =3D ptp_clock_index(ax88179a_ptp->ptp_clock);

[Severity: Medium]
Does this break when CONFIG_PTP_1588_CLOCK=3Dn?

With depends on PTP_1588_CLOCK_OPTIONAL, ptp_clock_register() returns NULL
(not an ERR_PTR) when PTP is disabled, and ptp_clock_index() returns -1.
Checking only IS_ERR() treats NULL as success, stores -1 into unsigned int
phc_index (wrapping to UINT_MAX), strips SG/TSO on AX88179A, and leaves
ax179_data->ptp active even though no PHC exists and ptp_classify_raw() is a
stub.  Also, AX88772D shares chip_version =3D=3D AX_VERSION_AX88179A and en=
ters
that case without checking ax179_data->is_ax88772d.

[ ... ]

> +no_dev:
> +	if (ax179_data->chip_version =3D=3D AX_VERSION_AX88179A)
> +		kfree(ax88179a_ptp->ctrlreq);
> +no_ctrlreq:
> +	usb_free_urb(ax88179a_ptp->urb);
> +err:
> +	kfree(ax88179a_ptp);
> +	ax179_data->ptp =3D NULL;
> +	return ret;
> +}

[Severity: Medium]
Are NETIF_F_SG and NETIF_F_TSO left permanently disabled on AX88179A if
ptp_clock_register() fails?

The no_dev error path frees PTP state without restoring dev->net->features,
hw_features, or vlan_features.  Deferring the feature-bit clearing until
after ptp_clock_register() succeeds avoids leaving the interface without
SG/TSO when bind continues with PTP disabled.

> +
> +void ax88179a_ptp_unregister(struct usbnet *dev)
> +{
> +	struct ax88179a_ptp *ax88179a_ptp;
> +	struct ax88179_data *ax179_data;
> +
> +	ax179_data =3D dev->driver_priv;
> +	ax88179a_ptp =3D ax179_data->ptp;
> +
> +	if (!ax179_data->ptp)
> +		return;
> +
> +	ax88179a_ptp->pps_ctrl(dev, false);
> +	ax88179a_ptp_kill_urbs(dev);
> +	if (ax179_data->chip_version =3D=3D AX_VERSION_AX88179A)
> +		cancel_work_sync(&ax88179a_ptp->req_tx_timestamp);
> +	cancel_work_sync(&ax88179a_ptp->process_ptp_info_buf);
> +
> +	if (ax179_data->chip_version =3D=3D AX_VERSION_AX88279) {
> +		ax88279_ptp_pbus_write_u32(dev, AX88279_PTP_LCK_CTRL0, 0);
> +		ax88279_ptp_pbus_write_u32(dev, AX88279_PTP_RX_CTRL0, 0);
> +		ax88279_ptp_pbus_write_u32(dev, AX88279_PTP_TX_CTRL0, 0);
> +	} else {
> +		u8 reg8 =3D 0;
> +
> +		ax88179_read_cmd(dev, AX_PTP_CMD,  AX88179A_PTP_CTRL_1, 0, 1, &reg8);
> +		reg8 &=3D ~(AX_PTP_CTRL_L3_EN | AX_PTP_CTRL_EN);
> +		ax88179_write_cmd(dev, AX_PTP_CMD, AX88179A_PTP_CTRL_1, 0, 1, &reg8);
> +		kfree(ax88179a_ptp->ctrlreq);
> +	}
> +	usb_free_urb(ax88179a_ptp->urb);
> +	skb_queue_purge(&ax88179a_ptp->tx_skbs);
> +
> +	if (ax88179a_ptp && ax88179a_ptp->ptp_clock)
> +		ptp_clock_unregister(ax88179a_ptp->ptp_clock);
> +
> +	kfree(ax179_data->ptp);
> +	ax179_data->ptp =3D NULL;
> +}

[Severity: Medium]
Should ptp_clock_unregister() be called before disabling hardware PTP
registers and tearing down driver resources?

Until ptp_clock_unregister() drains active /dev/ptpN operations, userspace
threads can concurrently execute adjfine(), adjtime(), gettime64(), and
settime64() while this function is turning off the hardware clock and PPS.
Also, ax179_data->ptp is freed before being cleared to NULL (and in
ax88179a_ptp_register() it is published before initialization finishes and
freed before NULLing on error).

> diff --git a/drivers/net/usb/ax88179a_ptp.h b/drivers/net/usb/ax88179a_pt=
p.h
> new file mode 100644
> index 0000000000000..42aeff3111408
> --- /dev/null
> +++ b/drivers/net/usb/ax88179a_ptp.h
> @@ -0,0 +1,244 @@

[ ... ]

> +// PTP TX information returned by AX87279-NIC in proprietary URB
> +struct ptp_info_279 {
> +	u8	reserved	:3,
> +		status		:1,
> +		msg_type	:4;
> +	__le16	sequence_id;
> +	__le32	nsec;
> +	__le32	sec_l;
> +	__le16	sec_h;
> +} __packed;
> +
> +// PTP TX information returned by AX88179A-NIC in proprietary URB
> +struct ptp_info_179a {
> +	u8	reserved	:3,
> +		status		:1,
> +		msg_type	:4;
> +	u8	sequence_id;
> +	__le32	nsec;
> +	__le32	sec_l;
> +	__le16	sec_h;
> +} __packed;

[Severity: Medium]
Are these C bitfields in packed USB wire-format structures safe on big-endi=
an
hosts?

On big-endian architectures, compilers pack bitfields MSB-first instead of
LSB-first, so status and msg_type will read the wrong bits from byte 0 and
break TX timestamp parsing.  Using a plain u8 field with explicit bitmasks =
or
FIELD_GET() makes the layout endian-independent.

[ ... ]

> +	struct urb *urb;
> +	struct usb_ctrlrequest *ctrlreq;
> +	unsigned char ep4_buf[AX88279_PTP_EP4_SIZE];
> +	struct ptp_info ptp_info_buf[AX88179A_PTP_INFO_BUF_SIZE];

[Severity: High]
Can embedding ep4_buf directly inside struct ax88179a_ptp cause DMA cacheli=
ne
sharing corruption on non-DMA-coherent architectures?

ax88279_ptp_read_ts() submits ptp->ep4_buf directly as a USB bulk-IN
DMA_FROM_DEVICE buffer while CPU threads concurrently access neighboring
fields on the same cachelines (such as ctrlreq, urb, and ptp_info_buf[0]).
On non-coherent ARM/ARM64/MIPS/PowerPC/RISC-V hosts, cache invalidation or
writeback on those shared cachelines can corrupt either the incoming DMA
timestamps or adjacent struct fields.  Allocating ep4_buf separately with
kmalloc() (or isolating it with __dma_from_device_group_begin()/end()) avoi=
ds
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-ptp-v2-0-2=
b0785e3c0e1@birger-koblitz.de?part=3D2
