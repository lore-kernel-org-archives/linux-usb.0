Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944610;
	b=tYoxSXifFZ2PXgPPG2+oC26tcr6F+qzWyUQDBxl+j2RJ/AJSp0UOVXXBvrO/rjMomJmU
	 7GjgvB9q7j4I6wSmiSJ9ejxczHhPgrKcHpGYjZHmTF4/YdMG4PN39+o9zOFTF7Q9QwFYf
	 wT4QzfTjr+fmTrXbcU1X9WZI2pz5jP4bKtbA+h1+9aISKnfBSPykOruc4476gSWjHxu6h
	 gD5Hj6G0FTCsR+yCbUFCodUdV3Q+KfZXXDfzyv3h5EMqNXESlLBpXTwjWoq4wSvtZsRt3
	 R3VlsuYr4wfkLrWNXFUQYvyPOX618rneywFNERkW3N0ELFf7vMclYDciXY6ZyJXjj2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944610;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=0KBS9eiVEMo0KiZl13KPjjvNmsn1cx6hzvBPZzM+bx8=;
	b=q7BmCEFOVt4Bn1V2Xxz2GnCiXfyvQQ0SUjApno69iUbmnDp2qoD3ozbenAoLJtYW+KJ8
	 tTrrecs89wrZfWFBmbt+le/EUHwpmth+ItqdnL2SdQfc4eh+guvRustH8VW4vQZKDLlRr
	 rslDdk3pfnJ6LhriLB7deA30hKOPmdlxRIKLhDssIdAmiLWI+N8YkzVSS26PyHJwVMwUi
	 y4e3N0OahSN0hONek/GU/6SDBfA8reCSwjnwjM+y/nfCnEc5JExYHXXs1c67DdQFZAuLd
	 lJrH+wMpZWyP+Pd5nFY4Vzdylm8FurxKxW0+vhFM63k0ljN3SK8uhTMW+vZv+7kUIUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Wy9saZVS;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=sYgxZz8R;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA7E606A32C;
	Sun, 29 Nov 2026 09:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA7E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Wy9saZVS;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=sYgxZz8R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795944608;
	bh=wt9nkukQJtSR+neF+OmkjT4+lSUdihQ9qtZMT8gcWoM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Wy9saZVSEjXrNUmo6pZQaQ+w9YryCZtXEx2IsARSum0ogNKVTGVHs6yNvl9zO+/VB
	 pRKtnrGqpt8PnVlWnx4ppVmvIa8kROUPW6WpI58PxmChBhk7KvNMEKQdXMzGayqHfT
	 Qy3psKCZKJdxENfMsjc5j/hhncVFjQ7JZM96e6KgPymQQlzuVypl2kGgNAsnKR7xjk
	 vdhA9aFKPlIZKBA0TtAWrsC9DhJCxiyUTBQsQluPcIb3I+p8b03kNhzmw+Bc/0K/1J
	 PRzD3b7qS8ni2BA1PN98wz2YhwvWP+7TyqQG/ioS6ZYDy36VvRkTQcEFnjt2Cahzxm
	 oXnCfU+kXnHsw==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 2990349B60; Sun, 29 Nov 2026 09:30:08 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795944603;
	bh=wt9nkukQJtSR+neF+OmkjT4+lSUdihQ9qtZMT8gcWoM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=sYgxZz8Ra8PJEdpNTFu3aOAv5wZZEuOdJ41EixDeFRVD78Z6KAkGyAVpGp1Ax3272
	 7EdYTuoJBr7RWdQKoBNWrj3iAmmlHNn078vPEojZ1IKUcO0hUchK84YH4xH7E9EFOi
	 Vx/Ej3lmOF4xIzaUPxMb+0k7XXooVmhwBwjEIt2cy2t6IFjQDIrfPbImv2UGVKxyWN
	 dUT53nKwCkUW+2cXspxzB2yOG7aCxWqUIA/MRKCwi/J5kgD8VIi3VHxECoUFRahjFN
	 CmSJAsUvqg++MXH8T1xe6W/ZRh+7lkz7bKw3h3wUF4yTsTEqTSQiVBV+peRstFlCPd
	 LvVghtNG7iulg==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 7D65849B55;
	Sun, 29 Nov 2026 09:30:03 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Sun, 29 Nov 2026 10:29:51 +0100
Subject: [PATCH net-next 2/3] net: usb: ax88179: Add PTP Implementation
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-ptp-v1-2-8148c402beaf@birger-koblitz.de>
References: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
In-Reply-To: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Richard Cochran <richardcochran@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birger Koblitz <mail@birger-koblitz.de>
X-Mailer: b4 0.14.2

Adds support to match TX timestamps for packets for which TX timestamps
are requested against TX timestamps received separately by the host and
processing of the hardware timestamps inserted in received frames.

For both AX88179A and AX88279 support for a PTP clock with adjfine(),
adjtime(), gettime64() and settime64() is added.

AX88179A and AX88279 implement reception of the TX timestamp information
differently: the AX279A uses USB bulk requests, whereas the AX88179A uses
a control transfer read. Since the control transfer reads via usbnet are
synchronous (in contrast to the AX88279A bulk reads), they are handled as
work items.

TX frames for which a timestamp is requested are copied to a separate
ptp->tx_skbs queue and matched in a delayed work against received TX
timestamps.

Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
---
 drivers/net/usb/Kconfig        |   1 +
 drivers/net/usb/Makefile       |   2 +-
 drivers/net/usb/ax88179a_ptp.c | 845 +++++++++++++++++++++++++++++++++++++++++
 drivers/net/usb/ax88179a_ptp.h | 249 ++++++++++++
 4 files changed, 1096 insertions(+), 1 deletion(-)

diff --git a/drivers/net/usb/Kconfig b/drivers/net/usb/Kconfig
index cc8f2e150339915908fe1c28dea82e1103bbf17d..2a811116d34dc1a5d2225d947662b983dac7ddfe 100644
--- a/drivers/net/usb/Kconfig
+++ b/drivers/net/usb/Kconfig
@@ -166,6 +166,7 @@ config USB_USBNET
 config USB_NET_AX8817X
 	tristate "ASIX AX88xxx Based USB 2.0 Ethernet Adapters"
 	depends on USB_USBNET
+	depends on PTP_1588_CLOCK_OPTIONAL
 	select CRC32
 	select PHYLINK
 	select AX88796B_PHY
diff --git a/drivers/net/usb/Makefile b/drivers/net/usb/Makefile
index 4026f19ecb826a6465de38f1d9bb0e4c0af80421..812adcf839dc4061d4d6ef27025a26723bd51927 100644
--- a/drivers/net/usb/Makefile
+++ b/drivers/net/usb/Makefile
@@ -13,7 +13,7 @@ obj-$(CONFIG_USB_LAN78XX)	+= lan78xx.o
 obj-$(CONFIG_USB_NET_AX8817X)	+= asix.o
 asix-y := asix_devices.o asix_common.o ax88172a.o
 obj-$(CONFIG_USB_NET_AX88179)      += ax88179.o
-ax88179-y := ax88179_178a.o ax88179a_devices.o ax88179_lib.o
+ax88179-y := ax88179_178a.o ax88179a_devices.o ax88179_lib.o ax88179a_ptp.o
 obj-$(CONFIG_USB_NET_CDCETHER)	+= cdc_ether.o
 obj-$(CONFIG_USB_NET_CDC_EEM)	+= cdc_eem.o
 obj-$(CONFIG_USB_NET_DM9601)	+= dm9601.o
diff --git a/drivers/net/usb/ax88179a_ptp.c b/drivers/net/usb/ax88179a_ptp.c
new file mode 100644
index 0000000000000000000000000000000000000000..9a04a93e509523436ccd19895b2a6cb6a819aea0
--- /dev/null
+++ b/drivers/net/usb/ax88179a_ptp.c
@@ -0,0 +1,845 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/ptp_clock_kernel.h>
+#include <linux/net_tstamp.h>
+#include <linux/ptp_classify.h>
+#include "ax88179_lib.h"
+#include "ax88179a_ptp.h"
+
+#define ptp_to_dev(ptp) container_of(ptp, struct ax88179a_ptp, ptp_ci)
+
+static int ax88279_ptp_pbus_write(struct usbnet *dev, u16 offset,
+				  u16 len, void *data)
+{
+	int ret;
+
+	ret = ax88179_write_cmd(dev, AX88279_PBUS_A32, offset,
+				AX88279_PTP_REG_BASE_ADDR_HI, len, data);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static int ax88279_ptp_pbus_write_u32(struct usbnet *dev, u16 offset, u32 data)
+{
+	u32 buf = data;
+
+	return ax88279_ptp_pbus_write(dev, offset, 4, &buf);
+}
+
+static int ax88279_ptp_clk_read(struct usbnet *dev, u16 offset, u16 len, void *data)
+{
+	int ret;
+
+	ret = ax88179_read_cmd(dev, AX_PTP_CLK, 0x0002, offset, len, data);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static int ax88279_ptp_clk_write(struct usbnet *dev, u16 offset, u16 len, void *data)
+{
+	int ret;
+
+	ret = ax88179_write_cmd(dev, AX88279_PBUS_A32, offset,
+				AX88279_PTP_REG_BASE_ADDR_HI, len, data);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+void ax88179a_process_rx_ts(struct sk_buff *skb, u64 timestamp_l, u64 timestamp_h)
+{
+	struct skb_shared_hwtstamps *shhwtstamps = skb_hwtstamps(skb);
+	u64 time64;
+
+	timestamp_h <<= 32;
+	timestamp_h |= (timestamp_l >> 32) & 0xFFFFFFFF;
+	time64 = (timestamp_h * NSEC_PER_SEC);
+	time64 += (timestamp_l & 0xFFFFFFFF);
+
+	memset(shhwtstamps, 0, sizeof(struct skb_shared_hwtstamps));
+
+	shhwtstamps->hwtstamp = ktime_sub_ns(ns_to_ktime(time64), 0);
+}
+
+static int ax88179a_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
+{
+	long ppb = scaled_ppm_to_ppb(scaled_ppm);
+	struct ax88179a_ptp *ax88179a_ptp;
+	struct ax88179_data *ax179_data;
+	bool neg_adj = false;
+	u32 new_addend_val;
+	u64 adjust_val;
+	int ret = 0;
+
+	ax88179a_ptp = ptp_to_dev(ptp);
+	ax179_data  = ax88179a_ptp->ax179_data;
+	if (ppb < 0) {
+		neg_adj = true;
+		ppb = -ppb;
+	}
+
+	adjust_val = AX88179A_BASE_ADDEND;
+	adjust_val *= ppb;
+	adjust_val = div_u64(adjust_val, NSEC_PER_SEC);
+
+	if (neg_adj)
+		new_addend_val = (u32)(AX88179A_BASE_ADDEND - adjust_val);
+	else
+		new_addend_val = (u32)(AX88179A_BASE_ADDEND + adjust_val);
+
+	if (ax179_data->chip_version == AX_VERSION_AX88279)
+		ret = ax88279_ptp_pbus_write_u32(ax88179a_ptp->dev, AX88179A_PTP_TIMER_ADDEND_VAL,
+						 new_addend_val);
+	else
+		ret = ax88179_write_u32(ax88179a_ptp->dev, AX_PTP_OP, AX_SET_ADDEND, 0,
+					new_addend_val);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static int ax88179a_ptp_adjtime(struct ptp_clock_info *ptp, s64 delta)
+{
+	struct ax88179a_ptp *ax88179a_ptp = ptp_to_dev(ptp);
+	u8 timestamp[AX_PTP_DATA_LEN] = {0};
+	struct ax88179_data *ax179_data;
+	bool delta_is_neg = false;
+	u64 sec, d, d_sec;
+	u32 d_nsec;
+	u32 nsec;
+	int ret;
+
+	ax179_data = ax88179a_ptp->ax179_data;
+	if (ax179_data->chip_version == AX_VERSION_AX88279)
+		ret = ax88279_ptp_clk_read(ax88179a_ptp->dev, AX88179A_PTP_GET_80B_LCK,
+					   AX_PTP_DATA_LEN, timestamp);
+	else
+		ret = ax88179_read_cmd(ax88179a_ptp->dev, AX_PTP_OP, AX_GET_LOCAL_CLOCK, 0,
+				       AX_GET_LOCAL_CLOCK_SIZE, timestamp);
+
+	if (ret < 0)
+		return ret;
+
+	nsec = get_unaligned_le32(timestamp);
+	sec = get_unaligned_le64(&timestamp[4]);
+	if (delta < 0)
+		delta_is_neg = true;
+	d = abs(delta);
+
+	d_sec = div_u64_rem(d, NSEC_PER_SEC, &d_nsec);
+	if (delta_is_neg) {
+		if (d_nsec > nsec) {
+			nsec += NSEC_PER_SEC;
+			sec -= 1;
+		}
+		nsec -= d_nsec;
+		sec -= d_sec;
+	} else {
+		nsec += d_nsec;
+		if (nsec > NSEC_PER_SEC) {
+			sec += 1;
+			nsec -= NSEC_PER_SEC;
+		}
+		sec += d_sec;
+	}
+	put_unaligned_le32(nsec, timestamp);
+	put_unaligned_le64(sec, &timestamp[4]);
+	/* Use only 48 bits for seconds */
+	timestamp[AX_PTP_DATA_LEN - 2] = 0;
+	timestamp[AX_PTP_DATA_LEN - 1] = 0;
+
+	if (ax179_data->chip_version == AX_VERSION_AX88279)
+		ret = ax88279_ptp_clk_write(ax88179a_ptp->dev, AX88179A_PTP_SET_80B_LCK,
+					    AX_PTP_DATA_LEN, timestamp);
+	else
+		ret = ax88179_write_cmd(ax88179a_ptp->dev, AX_PTP_OP, AX_SET_LOCAL_CLOCK, 0,
+					AX_SET_LOCAL_CLOCK_SIZE, &timestamp);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static int ax88179a_ptp_gettime64(struct ptp_clock_info *ptp,
+				  struct timespec64 *ts)
+{
+	struct ax88179a_ptp *ax88179a_ptp = ptp_to_dev(ptp);
+	u8 timestamp[AX_PTP_DATA_LEN] = {0};
+	struct ax88179_data *ax179_data;
+	u32 nsec;
+	u64 sec;
+	int ret;
+
+	ax179_data = ax88179a_ptp->ax179_data;
+	if (ax179_data->chip_version == AX_VERSION_AX88279)
+		ret = ax88279_ptp_clk_read(ax88179a_ptp->dev, AX88179A_PTP_GET_80B_LCK,
+					   AX_PTP_DATA_LEN, timestamp);
+	else
+		ret = ax88179_read_cmd(ax88179a_ptp->dev, AX_PTP_OP, AX_GET_LOCAL_CLOCK, 0,
+				       AX_GET_LOCAL_CLOCK_SIZE, timestamp);
+	if (ret < 0)
+		return ret;
+
+	nsec = get_unaligned_le32(timestamp);
+	sec = get_unaligned_le64(&timestamp[4]);
+	ts->tv_nsec = nsec;
+	ts->tv_sec = sec;
+
+	return 0;
+}
+
+static int ax88179a_ptp_settime64(struct ptp_clock_info *ptp,
+				  const struct timespec64 *ts)
+{
+	struct ax88179a_ptp *ax88179a_ptp = ptp_to_dev(ptp);
+	u8 timestamp[AX_PTP_DATA_LEN] = {0};
+	struct ax88179_data *ax179_data;
+	int ret;
+
+	ax179_data = ax88179a_ptp->ax179_data;
+	put_unaligned_le32((u32)ts->tv_nsec, timestamp);
+	put_unaligned_le64((u64)ts->tv_sec, &timestamp[4]);
+	/* Use only 48 bits for seconds */
+	timestamp[AX_PTP_DATA_LEN - 2] = 0;
+	timestamp[AX_PTP_DATA_LEN - 1] = 0;
+
+	if (ax179_data->chip_version == AX_VERSION_AX88279)
+		ret = ax88279_ptp_clk_write(ax88179a_ptp->dev, AX88179A_PTP_SET_80B_LCK,
+					    AX_PTP_DATA_LEN, timestamp);
+	else
+		ret = ax88179_write_cmd(ax88179a_ptp->dev, AX_PTP_OP, AX_SET_LOCAL_CLOCK, 0,
+					AX_SET_LOCAL_CLOCK_SIZE, &timestamp);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static int match_ptp_ts(struct ax88179a_ptp *ptp, struct ptp_header *ptp_hdr,
+			struct sk_buff *skb, int type)
+{
+	u16 sequence_id;
+
+	sequence_id = ntohs(ptp_hdr->sequence_id);
+	if (ptp->ax179_data->chip_version == AX_VERSION_AX88179A)
+		sequence_id &= 0xff;
+
+	while (ptp->ptp_info_buf_tail != ptp->ptp_info_buf_head) {
+		struct ptp_info *ptp_info = &ptp->ptp_info_buf[ptp->ptp_info_buf_tail];
+
+		if (ptp_info->sequence_id == sequence_id &&
+		    (ptp_hdr->tsmt & 0xf) == ptp_info->msg_type) {
+			struct skb_shared_hwtstamps shhwtstamps;
+			u64 timestamp_h, timestamp_l;
+			u8 msgtype;
+			u64 time64;
+
+			timestamp_l = ptp_info->nsec;
+			timestamp_h = ptp_info->sec;
+			time64 = timestamp_h * NSEC_PER_SEC;
+			time64 += timestamp_l & 0xFFFFFFFF;
+			memset(&shhwtstamps, 0, sizeof(shhwtstamps));
+			shhwtstamps.hwtstamp = ns_to_ktime(time64);
+
+			msgtype = ptp_get_msgtype(ptp_hdr, type);
+			if (ptp_hdr->flag_field[0] & 0x2 || (msgtype != 0 && msgtype != 3))
+				skb_tstamp_tx(skb, &shhwtstamps);
+		}
+		ptp->ptp_info_buf_tail++;
+		ptp->ptp_info_buf_tail %= AX88179A_PTP_QUEUE_SIZE;
+	}
+
+	return 0;
+}
+
+static void ax88279_process_tx_ts(struct work_struct *work)
+{
+	struct ptp_header *ptp_hdr;
+	struct sk_buff *skb, *tmp;
+	struct ax88179a_ptp *ptp;
+	int type;
+
+	ptp = container_of(work, struct ax88179a_ptp, process_ptp_info_buf);
+
+	skb_queue_walk_safe(&ptp->tx_skbs, skb, tmp) {
+		type = ptp_classify_raw(skb);
+		if (type != PTP_CLASS_NONE) {
+			ptp_hdr = ptp_parse_header(skb, type);
+			if (!ptp_hdr)
+				goto frame_err;
+		}
+		match_ptp_ts(ptp, ptp_hdr, skb, type);
+frame_err:
+		__skb_unlink(skb, &ptp->tx_skbs);
+		dev_kfree_skb_any(skb);
+	}
+}
+
+static void ax88279_read_ts_complete(struct urb *urb)
+{
+	struct ax88179_data *ax179_data;
+	struct ptp_info_279 *ptp_info;
+	struct ax88179a_ptp *ptp;
+	struct usbnet *dev;
+	int offset;
+
+	dev = urb->context;
+	ax179_data = dev->driver_priv;
+	if (!ax179_data)
+		return;
+
+	ptp = ax179_data->ptp;
+	if (!ptp)
+		return;
+
+	if (!netif_carrier_ok(dev->net))
+		return;
+
+	if (urb->status < 0) {
+		netdev_err(dev->net, "Timestamp URB status error: %d", urb->status);
+		goto out;
+	}
+
+	usb_mark_last_busy(dev->udev);
+
+	// There can only be 2 packets in this buffer
+	offset = (ptp->ep4_buf[AX88279_PTP_EP4_SIZE - 1] & AX_TS_SEG_1) ?
+			0 : (sizeof(struct ptp_info_279) * AX88179A_PTP_QUEUE_SIZE);
+
+	ptp_info = (struct ptp_info_279 *)&ptp->ep4_buf[offset];
+	for (int i = 0; i < AX88179A_PTP_QUEUE_SIZE; i++) {
+		int j;
+
+		j = ptp->ptp_info_buf_head;
+		if (ptp_info[i].status) {
+			ptp->ptp_info_buf[j].msg_type = ptp_info->msg_type;
+			ptp->ptp_info_buf[j].sequence_id = le16_to_cpu(ptp_info->sequence_id);
+			ptp->ptp_info_buf[j].nsec = le32_to_cpu(ptp_info->nsec);
+			ptp->ptp_info_buf[j].sec = le16_to_cpu(ptp_info->sec_h);
+			ptp->ptp_info_buf[j].sec <<= 32;
+			ptp->ptp_info_buf[j].sec |= le32_to_cpu(ptp_info->sec_l);
+			ptp->ptp_info_buf_head++;
+			ptp->ptp_info_buf_head %= AX88179A_PTP_QUEUE_SIZE;
+		}
+	}
+	schedule_work(&ptp->process_ptp_info_buf);
+out:
+	ptp->ptp_read_ts(dev);
+}
+
+void ax88179a_ptp_kill_urbs(struct usbnet *dev)
+{
+	struct ax88179_data *ax179_data = dev->driver_priv;
+
+	if (ax179_data->chip_version == AX_VERSION_AX88279 && ax179_data->ptp &&
+	    ax179_data->ptp->urb) {
+		netdev_info(dev->net, "PTP: killing URBs\n");
+		usb_kill_urb(ax179_data->ptp->urb);
+	}
+}
+
+static int ax88279_ptp_read_ts(struct usbnet *dev)
+{
+	struct ax88179_data *ax179_data = dev->driver_priv;
+	struct ax88179a_ptp *ptp = ax179_data->ptp;
+	struct urb *urb = ptp->urb;
+	int ret;
+
+	memset(ptp->ep4_buf, 0, AX88279_PTP_EP4_SIZE);
+	usb_fill_bulk_urb(urb, dev->udev,
+			  usb_rcvbulkpipe(dev->udev, 4),
+			  (void *)ptp->ep4_buf, AX88279_PTP_EP4_SIZE,
+			  (usb_complete_t)ax88279_read_ts_complete,
+			  dev);
+
+	ret = usb_submit_urb(urb, GFP_KERNEL);
+	if (ret == -ENODEV) {
+		netdev_err(dev->net, "Error submitting PTP bulk message: status=%d", ret);
+		netif_device_detach(dev->net);
+	}
+
+	urb->actual_length = 0;
+
+	return ret;
+}
+
+static int ax88179a_ptp_read_ts(struct usbnet *dev)
+{
+	struct ax88179_data *ax179_data = dev->driver_priv;
+	struct ax88179a_ptp *ptp = ax179_data->ptp;
+	struct ptp_info_179a *ptp_info;
+	int count = 0;
+	int ret;
+
+	ret = ax88179_read_cmd(dev, AX_PTP_TIMESTAMP_REQ, 0, 0, AX88279_PTP_EP4_SIZE, ptp->ep4_buf);
+	if (ret < 0) {
+		netdev_err(dev->net, "Error submitting PTP control message: status=%d", ret);
+		netif_device_detach(dev->net);
+		return ret;
+	}
+
+	ptp_info = (struct ptp_info_179a *)&ptp->ep4_buf;
+	for (int i = 0; i < AX88179A_PTP_QUEUE_SIZE; i++) {
+		if (ptp_info[i].status) {
+			int j;
+
+			j = ptp->ptp_info_buf_head;
+			ptp->ptp_info_buf[j].msg_type = ptp_info->msg_type;
+			ptp->ptp_info_buf[j].sequence_id = ptp_info->sequence_id;
+			ptp->ptp_info_buf[j].nsec = le32_to_cpu(ptp_info->nsec);
+			ptp->ptp_info_buf[j].sec = le16_to_cpu(ptp_info->sec_h);
+			ptp->ptp_info_buf[j].sec <<= 32;
+			ptp->ptp_info_buf[j].sec |= le32_to_cpu(ptp_info->sec_l);
+			ptp->ptp_info_buf_head++;
+			ptp->ptp_info_buf_head %= AX88179A_PTP_QUEUE_SIZE;
+			count++;
+		}
+	}
+
+	if (count)
+		schedule_work(&ptp->process_ptp_info_buf);
+
+	return 0;
+}
+
+static void ax88179a_ptp_read_ts_work(struct work_struct *work)
+{
+	struct ax88179a_ptp *ptp;
+	struct usbnet *dev;
+
+	ptp = container_of(work, struct ax88179a_ptp, req_tx_timestamp);
+	dev = ptp->dev;
+
+	ax88179a_ptp_read_ts(dev);
+}
+
+static int ax88179a_ptp_enable(struct ptp_clock_info *ptp,
+			       struct ptp_clock_request *rq, int on)
+{
+	return -EOPNOTSUPP;
+}
+
+static int ax88179a_ptp_pps_ctrl(struct usbnet *dev, bool enable)
+{
+	struct ax88179_data *ax179_data = dev->driver_priv;
+	u32 reg32 = 0;
+	int ret = 0;
+
+	if (!ax179_data->ptp)
+		return 0;
+
+	ret = ax88179_read_cmd(dev, AX88179A_PBUS_REG, 0x1894, 0x000F, 4, &reg32);
+	if (ret < 0)
+		return ret;
+
+	reg32 &= ~0x01000000;
+	if (enable)
+		reg32 |= 0x01000000;
+
+	ret = ax88179_write_cmd(dev, AX88179A_PBUS_REG, 0x1894, 0x000F, 4, &reg32);
+
+	return ret;
+}
+
+static int ax88279_ptp_pps_ctrl(struct usbnet *dev, bool enable)
+{
+	struct ax88179_data *ax179_data = dev->driver_priv;
+	u32 reg32 = 0;
+	int ret = 0;
+
+	if (!ax179_data->ptp)
+		return 0;
+
+	ret = ax88179_read_cmd(dev, AX88279_PBUS_A32, 0xF8C8, 0x000C, 4, &reg32);
+	if (ret < 0)
+		return ret;
+
+	reg32 &= ~0x00004000;
+	if (enable)
+		reg32 |= 0x00004000;
+
+	ret = ax88179_write_cmd(dev, AX88279_PBUS_A32, 0xF8C8, 0x000C, 4, &reg32);
+
+	return ret;
+}
+
+static int ax88179a_ptp_config(struct usbnet *dev, int speed)
+{
+	struct ax88179_data *ax179_data = dev->driver_priv;
+	u32 new_addend_val = AX88179A_BASE_ADDEND;
+	struct ax88179a_ptp *ptp_data;
+	u8 ptp_tx_delay[5] = { 0 };
+	u8 ptp_rx_delay[5] = { 0 };
+	u32 timeout = 0;
+	u8 ptpset = 0;
+	u8 reg8 = 0;
+	int ret;
+
+	if (!ax179_data->ptp)
+		return -EOPNOTSUPP;
+	ptp_data = ax179_data->ptp;
+
+	ret = ax88179a_ptp_pps_ctrl(dev, true);
+	if (ret < 0)
+		return ret;
+
+	ax88179_write_cmd(dev, AX_PTP_OP, AX_SET_ADDEND, 0, AX_SET_ADDEND_SIZE, &new_addend_val);
+
+	ret = ax88179_write_u8(dev, AX_PTP_CMD, AX88179A_PTP_TIMER_PERIOD, 0, AX_PTP_PERIOD);
+	if (ret < 0)
+		return ret;
+
+	ret = ax88179_read_cmd(dev, AX_PTP_CMD, AX88179A_PTP_CTRL_2, 0, 1, &reg8);
+	if (ret < 0)
+		return ret;
+	reg8 |= AX_PTP_CTRL_SET_PERIOD;
+	ret = ax88179_write_cmd(dev, AX_PTP_CMD, AX88179A_PTP_CTRL_2, 0, 1, &reg8);
+	if (ret < 0)
+		return ret;
+
+	ret = ax88179_read_cmd(dev, AX_PTP_CMD, AX88179A_PTP_CTRL_1, 0, 1, &ptpset);
+	if (ret < 0)
+		return ret;
+	ptpset |= AX_PTP_CTRL_L3_EN | AX_PTP_CTRL_EN | AX_PTP_TX_PLUS_DELAY |
+		  AX_PTP_TX_FILTER_GENERAL_MSG | AX_PTP_RX_FILTER_GENERAL_MSG;
+	ax88179_write_u8(dev, AX_PTP_CMD, AX88179A_PTP_CTRL_1, 0, ptpset);
+	ax88179_write_u8(dev, AX_PTP_CMD, AX88179A_PTP_MEM_SEG_SIZE, 0,
+			 sizeof(struct ptp_info_179a) * AX88179A_PTP_QUEUE_SIZE);
+
+	do {
+		ax88179_write_u8(dev, AX_PTP_CMD, AX88179A_PTP_MEM_SEG_SET, 0, 0);
+		ret = ax88179_read_cmd(dev, AX_PTP_CMD, AX88179A_PTP_MEM_SEG_STATUS,
+				       0, 1, &reg8);
+		if (ret < 0)
+			return ret;
+		reg8 &= AX_PTP_MEM_SEG_MASK;
+
+		if (timeout++ > 5)
+			break;
+	} while (reg8 != AX_PTP_MEM_SEG_0);
+
+	ax88179_write_u32(dev, AX_PTP_OP, AX_SET_ACTIVE_TIME, 0, AX_PPS_ACTIVE_DEFAULT_TIME);
+
+	switch (speed) {
+	case ETHER_LINK_10:
+		ptp_tx_delay[0] = 0xB7;
+		ptp_tx_delay[1] = 0x0F;
+		ptp_tx_delay[4] = ptpset;
+		ptp_rx_delay[0] = 0xAC;
+		ptp_rx_delay[1] = 0x0A;
+		ptp_rx_delay[4] = ptpset;
+		break;
+	case ETHER_LINK_100:
+		ptp_tx_delay[0] = 0x64;
+		ptp_tx_delay[4] = ptpset;
+		ptp_rx_delay[0] = 0x22;
+		ptp_rx_delay[1] = 0x01;
+		ptp_rx_delay[4] = ptpset;
+		break;
+	case ETHER_LINK_1000:
+	default:
+		ptp_tx_delay[0] = 0x6E;
+		ptp_tx_delay[4] = ptpset;
+		ptp_rx_delay[0] = 0xE4;
+		ptp_rx_delay[4] = ptpset;
+		break;
+	}
+
+	ax88179_write_cmd(dev, AX_PTP_OP, AX_SET_TX_PHY_DELAY, 0,
+			  AX_SET_TX_PHY_DELAY_SIZE, ptp_tx_delay);
+	ax88179_write_cmd(dev, AX_PTP_OP, AX_SET_RX_PHY_DELAY, 0,
+			  AX_SET_RX_PHY_DELAY_SIZE, ptp_rx_delay);
+
+	ptp_data->tx_tstamp = true;
+	ptp_data->rx_tstamp = true;
+
+	return 0;
+}
+
+static int ax88279_ptp_config(struct usbnet *dev, int speed)
+{
+	u8 reg8 = 0;
+	int ret;
+
+	ax88279_ptp_pps_ctrl(dev, true);
+
+	ax88279_ptp_pbus_write_u32(dev, AX_PTP_TX_MEM_SETTING,
+				   (AX_PTP_MEM_SEG_SIZE_279 << 24) |
+				   (AX_PTP_MEM_START_ADDR << 8) | AX_PTP_PTP_CPU_EN);
+
+	ax88279_ptp_pbus_write_u32(dev, AX_PTP_PPS_ACTIVE_TIME, AX_PPS_ACTIVE_DEFAULT_TIME);
+
+	ax88279_ptp_pbus_write_u32(dev, AX_PTP_LCK_CTRL0,
+				   AX_PTP_LCK_CTRL0_EN | AX_PTP_LCK_CTRL0_80B_NS_EN |
+				   AX_PTP_LCK_CTRL0_80B_S_EN | AX_PTP_LCK_CTRL0_48B_EN |
+				   AX_PTP_LCK_CTRL0_PPS_EN | AX_PTP_LCK_CTRL0_TX_DEL_VEC);
+
+	ax88279_ptp_pbus_write_u32(dev, AX88179A_PTP_TIMER_ADDEND_VAL, AX88179A_BASE_ADDEND);
+	ax88279_ptp_pbus_write_u32(dev, AX88179A_PTP_TIMER_PERIOD_VAL, AX_PTP_PERIOD);
+
+	ret = ax88179_read_cmd(dev, AX_ACCESS_MAC, AX_MAC_BFM_CTRL, 1, 1, &reg8);
+	if (ret < 0)
+		goto out;
+	reg8 |= AX_CS_TRAIL_UDPV4_EN | AX_CS_TRAIL_UDPV6_EN;
+	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_MAC_BFM_CTRL, 1, 1, &reg8);
+
+	switch (speed) {
+	case SPEED_100:
+		ax88179_write_u32(dev, AX88279_PBUS_A32, AX_TX_READY_CTRL,
+				  AX88279_PBUS_REG_BASE_ADDR_HI,
+				  (AX_IPG_COUNTER_100M) |
+				  (AX_SOF_DELAY_COUNTER_100M << 8) |
+				  (AX_VAILD_DELAY_COUNTER_100M << 16));
+
+		ax88279_ptp_pbus_write_u32(dev, AX_PTP_RX_CTRL0, AX_PTP_RX_CTRL0_DEFAULT);
+		ax88279_ptp_pbus_write_u32(dev, AX_PTP_TX_CTRL0,
+					   AX_PTP_TX_CTRL0_DEFAULT |
+					   (0x10 << AX_TXC0_VAL_DELAY_CNT_SHIFT));
+		break;
+
+	case SPEED_1000:
+		ax88179_write_u32(dev, AX88279_PBUS_A32, AX_TX_READY_CTRL,
+				  AX88279_PBUS_REG_BASE_ADDR_HI, (AX_IPG_COUNTER_1G) |
+				  (AX_SOF_DELAY_COUNTER_1G << 8) |
+				  (AX_VAILD_DELAY_COUNTER_1G << 16));
+
+		ax88279_ptp_pbus_write_u32(dev, AX_PTP_RX_CTRL0, AX_PTP_RX_CTRL0_DEFAULT);
+		ax88279_ptp_pbus_write_u32(dev, AX_PTP_TX_CTRL0,
+					   AX_PTP_TX_CTRL0_DEFAULT |
+					   (0x8 << AX_TXC0_VAL_DELAY_CNT_SHIFT));
+		break;
+
+	case SPEED_2500:
+		ax88279_ptp_pbus_write_u32(dev, AX_PTP_RX_CTRL0,
+					   AX_PTP_RX_CTRL0_DEFAULT | AX_PTP_RXC0_XGMII_EN);
+		ax88279_ptp_pbus_write_u32(dev, AX_PTP_TX_CTRL0,
+					   AX_PTP_TX_CTRL0_DEFAULT |
+					   AX_PTP_TXC0_XGMII_EN |
+					   (0x8 << AX_TXC0_VAL_DELAY_CNT_SHIFT));
+		break;
+
+	default:
+		break;
+	}
+
+	ax88279_ptp_pbus_write_u32(dev, AX88179A_PTP_TX_DELAY, 0);
+	ax88279_ptp_pbus_write_u32(dev, AX88179A_PTP_RX_DELAY, 0);
+
+	ax88179_write_u8(dev, AX_PTP_TOD_CTRL, (AX_PTP_TS_INT | AX_EXT_INT), 0,
+			 AX_EXT_INT_ON | AX_PTP_TX_TX_INT_EN);
+	ax88179_write_u32(dev, AX88279_PBUS_A32, AX_MAC_CLK_CTRL, AX88279_PBUS_REG_BASE_ADDR_HI, 0);
+
+	ax88179_write_u32(dev, AX88279_PBUS_A32, AX_MAC_CLK_CTRL, AX88279_PBUS_REG_BASE_ADDR_HI,
+			  (0 << AX_DIVIDE_PTP_CLK_SHIFT) |
+			  (1 << AX_DIVIDE_AES_CLK_SHIFT) |
+			  AX_PTP_CLK_EN | AX_AES_CLK_EN |
+			  AX_PTP_CLK_SELECT_DIVIDE |
+			  AX_AES_CLK_SELECT_DIVIDE |
+			  AX_XGMAC_TX_CLK_EN |
+			  AX_XGMAC_RX_CLK_EN);
+
+out:
+	return ret;
+}
+
+int ax88179a_hwtstamp_set(struct net_device *net,
+			  struct kernel_hwtstamp_config *config,
+			  struct netlink_ext_ack *extack)
+{
+	struct ax88179_data *ax179_data = netdev2data(net);
+	struct ax88179a_ptp *ptp_data = ax179_data->ptp;
+
+	if (!ax179_data->ptp)
+		return -EOPNOTSUPP;
+
+	switch (config->tx_type) {
+	case HWTSTAMP_TX_OFF:
+		/* Cannot disable rx/tx timestamping separately.
+		 * Do nothing here.
+		 */
+		ptp_data->tx_tstamp = false;
+		break;
+
+	case HWTSTAMP_TX_ON:
+		ptp_data->tx_tstamp = true;
+		break;
+	default:
+		return -ERANGE;
+	}
+
+	if (config->rx_filter == HWTSTAMP_FILTER_NONE) {
+		/* Couldn't disable rx/tx timestamping separately.
+		 * Do nothing here.
+		 */
+		ptp_data->rx_tstamp = false;
+	} else {
+		ptp_data->rx_tstamp = true;
+		/* TS is set for all frame types, not only those requested */
+		config->rx_filter = HWTSTAMP_FILTER_ALL;
+	}
+
+	return 0;
+}
+
+int ax88179a_hwtstamp_get(struct net_device *net,
+			  struct kernel_hwtstamp_config *config)
+{
+	struct ax88179_data *ax179_data = netdev2data(net);
+	struct ax88179a_ptp *ptp_data = ax179_data->ptp;
+
+	if (!ax179_data->ptp)
+		return -EOPNOTSUPP;
+
+	config->tx_type = ptp_data->tx_tstamp ? HWTSTAMP_TX_ON : HWTSTAMP_TX_OFF;
+	config->rx_filter = ptp_data->rx_tstamp ? HWTSTAMP_FILTER_ALL :
+			    HWTSTAMP_FILTER_NONE;
+
+	return 0;
+}
+
+static struct ptp_clock_info ax88179a_ptp_clock = {
+	.owner		= THIS_MODULE,
+	.name		= "ASIX88179A PTP",
+	.max_adj	= 100000000,
+	.n_ext_ts	= 0,
+	.n_per_out	= 0,
+	.n_pins		= 0,
+	.pps		= 0,
+	.adjfine	= ax88179a_ptp_adjfine,
+	.adjtime	= ax88179a_ptp_adjtime,
+	.gettime64	= ax88179a_ptp_gettime64,
+	.settime64	= ax88179a_ptp_settime64,
+	.enable		= ax88179a_ptp_enable,
+	.verify		= NULL,
+	.pin_config	= NULL,
+};
+
+int ax88179a_ptp_register(struct usbnet *dev)
+{
+	struct ax88179a_ptp *ax88179a_ptp;
+	struct ax88179_data *ax179_data;
+	u8 ptp_ver;
+	int ret = 0;
+
+	ax179_data = dev->driver_priv;
+	ax88179a_ptp = kzalloc_obj(*ax88179a_ptp);
+	if (!ax88179a_ptp)
+		return -ENOMEM;
+
+	ax179_data->ptp = ax88179a_ptp;
+	ax88179a_ptp->dev = dev;
+	ax88179a_ptp->ax179_data = ax179_data;
+
+	ax88179a_ptp->ptp_info_buf_head = 0;
+	ax88179a_ptp->ptp_info_buf_tail = 0;
+	INIT_WORK(&ax88179a_ptp->process_ptp_info_buf, ax88279_process_tx_ts);
+	INIT_WORK(&ax88179a_ptp->req_tx_timestamp, ax88179a_ptp_read_ts_work);
+	skb_queue_head_init(&ax88179a_ptp->tx_skbs);
+
+	switch (ax179_data->chip_version) {
+	case AX_VERSION_AX88279:
+		ax88179a_ptp->urb = usb_alloc_urb(0, GFP_KERNEL);
+		if (!ax88179a_ptp->urb)
+			goto err;
+		ax88179a_ptp->pps_ctrl = ax88279_ptp_pps_ctrl;
+		ax88179a_ptp->ptp_config = ax88279_ptp_config;
+		ax88179a_ptp->ptp_read_ts = ax88279_ptp_read_ts;
+		netdev_info(dev->net, "PTP enabled on AX88279\n");
+		break;
+
+	case AX_VERSION_AX88179A:
+		ax88179a_ptp->urb = usb_alloc_urb(0, GFP_KERNEL);
+		if (!ax88179a_ptp->urb)
+			goto err;
+		ax88179a_ptp->ctrlreq = kzalloc_obj(*ax179_data->ptp->ctrlreq);
+		if (!ax88179a_ptp->ctrlreq)
+			goto no_ctrlreq;
+		if (ax88179_read_cmd(dev, AX88179A_ACCESS_BL,
+				     AX88179A_HW_EC_VERSION, 1, 1, &ptp_ver) < 0)
+			return 0;
+
+		if (ptp_ver < 3) {
+			netdev_warn(dev->net, "PTP on AX88179A version %d < 3 unsupported\n",
+				    ptp_ver);
+			return 0;
+		}
+		netdev_info(dev->net, "PTP on AX88179A version %d enabled\n", ptp_ver);
+
+		ax88179a_ptp->pps_ctrl = ax88179a_ptp_pps_ctrl;
+		ax88179a_ptp->ptp_config = ax88179a_ptp_config;
+		ax88179a_ptp->ptp_read_ts = ax88179a_ptp_read_ts;
+
+		// PTP excludes TSO and SG on AX88179A
+		dev->net->features &= ~(NETIF_F_SG | NETIF_F_TSO);
+		dev->net->hw_features &= ~(NETIF_F_SG | NETIF_F_TSO);
+		dev->net->vlan_features &= ~(NETIF_F_SG | NETIF_F_TSO);
+		break;
+
+	default:
+		netdev_warn(dev->net, "PTP not supported\n");
+		ret = -EOPNOTSUPP;
+		goto no_ctrlreq;
+	};
+
+	ax88179a_ptp->ptp_ci = ax88179a_ptp_clock;
+	ax88179a_ptp->ptp_clock = ptp_clock_register(&ax88179a_ptp->ptp_ci, &dev->udev->dev);
+
+	if (IS_ERR(ax88179a_ptp->ptp_clock)) {
+		dev_err(&dev->udev->dev, "ptp_clock_register failed\n");
+		ret = PTR_ERR(ax88179a_ptp->ptp_clock);
+		goto err;
+	}
+
+	ax88179a_ptp->phc_index = ptp_clock_index(ax88179a_ptp->ptp_clock);
+
+	ax88179a_ptp->ax179_data = ax179_data;
+
+	return 0;
+
+no_ctrlreq:
+	kfree(ax88179a_ptp->urb);
+err:
+	kfree(ax88179a_ptp);
+	return ret;
+}
+
+void ax88179a_ptp_unregister(struct usbnet *dev)
+{
+	struct ax88179a_ptp *ax88179a_ptp;
+	struct ax88179_data *ax179_data;
+
+	ax179_data = dev->driver_priv;
+	ax88179a_ptp = ax179_data->ptp;
+
+	if (!ax179_data->ptp)
+		return;
+
+	ax88179a_ptp->pps_ctrl(dev, false);
+	cancel_work_sync(&ax88179a_ptp->process_ptp_info_buf);
+
+	if (ax179_data->chip_version == AX_VERSION_AX88279) {
+		ax88279_ptp_pbus_write_u32(dev, AX88279_PTP_LCK_CTRL0, 0);
+		ax88279_ptp_pbus_write_u32(dev, AX88279_PTP_RX_CTRL0, 0);
+		ax88279_ptp_pbus_write_u32(dev, AX88279_PTP_TX_CTRL0, 0);
+		usb_free_urb(ax88179a_ptp->urb);
+	} else {
+		u8 reg8 = 0;
+
+		ax88179_read_cmd(dev, AX_PTP_CMD,  AX88179A_PTP_CTRL_1, 0, 1, &reg8);
+		reg8 &= ~(AX_PTP_CTRL_L3_EN | AX_PTP_CTRL_EN);
+		ax88179_write_cmd(dev, AX_PTP_CMD, AX88179A_PTP_CTRL_1, 0, 1, &reg8);
+		kfree(ax88179a_ptp->ctrlreq);
+	}
+	skb_queue_purge(&ax88179a_ptp->tx_skbs);
+
+	if (ax88179a_ptp && ax88179a_ptp->ptp_clock)
+		ptp_clock_unregister(ax88179a_ptp->ptp_clock);
+
+	kfree(ax179_data->ptp);
+}
diff --git a/drivers/net/usb/ax88179a_ptp.h b/drivers/net/usb/ax88179a_ptp.h
new file mode 100644
index 0000000000000000000000000000000000000000..534e73cdc951ebdac57caf9109e9b5552fd46961
--- /dev/null
+++ b/drivers/net/usb/ax88179a_ptp.h
@@ -0,0 +1,249 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#include <linux/ptp_clock_kernel.h>
+
+#ifndef __LINUX_USBNET_AX88179A_PTP_H
+#define __LINUX_USBNET_AX88179A_PTP_H
+
+#define AX88179A_BASE_ADDEND		0xCCCCCCCC
+#define AX88179A_PTP_TIMER_ADDEND_VAL	0x1030
+
+#define AX_PTP_CMD			0x09
+#define AX_PTP_OP			0x0E
+#define AX_SET_LOCAL_CLOCK		0x01
+#define AX_SET_LOCAL_CLOCK_SIZE		0x0A
+#define AX_GET_LOCAL_CLOCK		0x02
+#define AX_GET_LOCAL_CLOCK_SIZE		0x0A
+#define AX_SET_ADDEND			0x03
+#define AX_SET_ADDEND_SIZE		0x04
+
+#define AX88179A_PTP_TIMER_PERIOD	0x0A
+#define AX_PTP_PERIOD			0x0A
+#define AX88179A_PTP_TIMER_PERIOD_VAL	0x1034
+
+#define AX88179A_PTP_GET_80B_LCK	0x1014
+#define AX88179A_PTP_SET_80B_LCK	0x1008
+#define AX_PTP_DATA_LEN			0x000C
+
+#define AX_PTP_CLK_EN			0x010000
+#define AX_PTP_CLK_SELECT_DIVIDE	0x040000
+
+#define AX88179A_PBUS_REG		0x10
+#define AX_PTP_CLK			0x13
+
+#define AX88279_PTP_LCK_CTRL0		0x1000
+#define AX_PTP_LCK_CTRL0_EN		0x0001
+#define AX_PTP_LCK_CTRL0_80B_NS_EN	0x0002
+#define AX_PTP_LCK_CTRL0_80B_S_E	0x0004
+#define AX_PTP_LCK_CTRL0_48B_EN		0x0008
+#define AX_PTP_LCK_CTRL0_PPS_EN	        0x0010
+#define AX_PTP_LCK_CTRL0_TX_DEL_VEC	0x0040
+
+#define AX88279_PTP_RX_CTRL0		0x2000
+#define AX88279_PTP_TX_CTRL0		0x3000
+
+#define AX88179A_PTP_CTRL_1		0x00
+#define AX_PTP_CTRL_EN			0x01
+#define AX_PTP_CTRL_L3_EN		0x02
+#define AX_PTP_TX_FILTER_GENERAL_MSG    0x08
+#define AX_PTP_RX_FILTER_GENERAL_MSG    0x10
+#define AX_PTP_TX_PLUS_DELAY		0x20
+#define AX88179A_PTP_MEM_SEG_SIZE	0x21
+
+#define AX88179A_PTP_CTRL_2		0x01
+#define AX_PTP_CTRL_SET_PERIOD		0x08
+
+#define AX88179A_PTP_MEM_SEG_SIZE	0x21
+#define AX88179A_PTP_MEM_SEG_SET	0x22
+#define AX88179A_PTP_MEM_SEG_STATUS	0x23
+#define AX_PTP_MEM_SEG_MASK		0x01
+#define AX_PTP_MEM_SEG_0		0
+
+#define AX_SET_ACTIVE_TIME		0x06
+#define AX_SET_ACTIVE_TIME_SIZE		0x04
+
+#define AX_SET_TX_PHY_DELAY		0x07
+#define AX_SET_TX_PHY_DELAY_SIZE	0x05
+#define AX_SET_RX_PHY_DELAY		0x08
+#define AX_SET_RX_PHY_DELAY_SIZE	AX_SET_TX_PHY_DELAY_SIZE
+
+#define AX_MAC_BFM_CTRL			0xC1
+#define AX_CS_TRAIL_UDPV4_EN		0x40
+#define AX_CS_TRAIL_UDPV6_EN		0x80
+
+#define AX_PTP_TIMESTAMP_REQ		0x0A
+
+/* PBUS registers/settings for AX88279 */
+
+#define AX88279_PBUS_A32		0x11
+#define AX88279_PBUS_REG_BASE_ADDR_HI	0x0013
+#define AX88279_PTP_REG_BASE_ADDR_HI	0x0012
+
+#define AX_PTP_TX_MEM_SETTING		0x0000
+#define AX_PTP_PTP_CPU_EN		0x0001
+#define AX_PTP_MEM_SEG_SIZE_279		0x41
+#define AX_PTP_MEM_START_ADDR		0x800
+
+#define AX_PTP_LCK_CTRL0		0x1000
+#define AX_PTP_LCK_CTRL0_EN		0x0001
+#define AX_PTP_LCK_CTRL0_80B_NS_EN	0x0002
+#define AX_PTP_LCK_CTRL0_80B_S_EN	0x0004
+#define AX_PTP_LCK_CTRL0_48B_EN		0x0008
+#define AX_PTP_LCK_CTRL0_PPS_EN		0x0010
+#define AX_PTP_LCK_CTRL0_TX_DEL_VEC	0x0040
+
+#define AX_PTP_PPS_ACTIVE_TIME		0x1040
+#define AX_PPS_ACTIVE_DEFAULT_TIME	0x1DCD6500
+#define AX88179A_PTP_RX_DELAY		0x103C
+#define AX88179A_PTP_TX_DELAY		0x1038
+
+#define AX_TX_READY_CTRL		0x1008
+
+#define AX_MAC_CLK_CTRL			0x3004
+
+#define AX_PTP_CLK_EN			0x010000
+#define AX_AES_CLK_EN			0x020000
+#define AX_AES_CLK_SELECT_DIVIDE	0x080000
+#define AX_XGMAC_TX_CLK_EN		0x100000
+#define AX_XGMAC_RX_CLK_EN		0x200000
+
+#define AX_PTP_TOD_CTRL			0x15
+#define AX_PTP_TS_INT			0x02
+#define AX_EXT_INT			0x04
+#define AX_EXT_INT_ON			0x10
+#define AX_PTP_TX_TX_INT_EN		0x40
+
+#define AX_IPG_COUNTER_100M		0x28
+#define AX_SOF_DELAY_COUNTER_100M	0x1C
+#define AX_VAILD_DELAY_COUNTER_100M	0x0F
+
+#define AX_IPG_COUNTER_1G		0x22
+#define AX_SOF_DELAY_COUNTER_1G		0x06
+#define AX_VAILD_DELAY_COUNTER_1G	0x07
+
+#define AX_PTP_RX_CTRL0					0x2000
+	#define AX_PTP_RXC0_EN				0x0001
+	#define AX_PTP_RXC0_XGMII_EN			0x0002
+	#define AX_RXC0_PARSER_L2_EN			0x0010
+	#define AX_RXC0_PARSER_L2_PTP_EN		0x0020
+	#define AX_RXC0_PARSER_IPV4_EN			0x0040
+	#define AX_RXC0_PARSER_IPV6_EN			0x0080
+	#define AX_RXC0_PARSER_VLAN_EN			0x0100
+	#define AX_RXC0_PARSER_PPPOE_EN			0x0200
+	#define AX_RXC0_PARSER_SNAP_EN			0x0400
+	#define AX_RXC0_PARSER_UDP_EN			0x0800
+	#define AX_RXC0_PARSER_UDPV6_EN			0x1000
+	#define AX_RXC0_PARSER_UDP_PTP_EN		0x2000
+	#define AX_RXC0_PARSER_UDPV6_PTP_EN		0x4000
+	#define AX_RXC0_PARSER_EVENT_PORT_EN		0x00010000
+	#define AX_RXC0_VAL_DELAY_CNT_SHIFT		24
+
+#define AX_PTP_TX_CTRL0					0x3000
+	#define AX_PTP_TXC0_EN				0x0001
+	#define AX_PTP_TXC0_XGMII_EN			0x0002
+	#define AX_TXC0_PARSER_L2_EN			0x0010
+	#define AX_TXC0_PARSER_L2_PTP_EN		0x0020
+	#define AX_TXC0_PARSER_IPV4_EN			0x0040
+	#define AX_TXC0_PARSER_IPV6_EN			0x0080
+	#define AX_TXC0_PARSER_VLAN_EN			0x0100
+	#define AX_TXC0_PARSER_PPPOE_EN			0x0200
+	#define AX_TXC0_PARSER_SNAP_EN			0x0400
+	#define AX_TXC0_PARSER_UDP_EN			0x0800
+	#define AX_TXC0_PARSER_UDPV6_EN			0x1000
+	#define AX_TXC0_PARSER_UDP_PTP_EN		0x2000
+	#define AX_TXC0_PARSER_UDPV6_PTP_EN		0x4000
+	#define AX_TXC0_PARSER_EVENT_PORT_EN		0x00010000
+	#define AX_TXC0_VAL_DELAY_CNT_SHIFT		24
+
+#define AX_PTP_RX_CTRL0_DEFAULT \
+	(AX_PTP_RXC0_EN | AX_RXC0_PARSER_L2_EN | AX_RXC0_PARSER_L2_PTP_EN	| \
+	 AX_RXC0_PARSER_IPV4_EN | AX_RXC0_PARSER_IPV6_EN			| \
+	 AX_RXC0_PARSER_VLAN_EN | AX_RXC0_PARSER_PPPOE_EN			| \
+	 AX_RXC0_PARSER_SNAP_EN | AX_RXC0_PARSER_UDP_EN				| \
+	 AX_RXC0_PARSER_UDPV6_EN | AX_RXC0_PARSER_UDP_PTP_EN			| \
+	 AX_RXC0_PARSER_UDPV6_PTP_EN | AX_RXC0_PARSER_EVENT_PORT_EN)
+
+#define AX_PTP_TX_CTRL0_DEFAULT \
+	(AX_PTP_TXC0_EN | AX_TXC0_PARSER_L2_EN | AX_TXC0_PARSER_L2_PTP_EN	| \
+	 AX_TXC0_PARSER_IPV4_EN | AX_TXC0_PARSER_IPV6_EN			| \
+	 AX_TXC0_PARSER_VLAN_EN | AX_TXC0_PARSER_PPPOE_EN			| \
+	 AX_TXC0_PARSER_SNAP_EN | AX_TXC0_PARSER_UDP_EN				| \
+	 AX_TXC0_PARSER_UDPV6_EN | AX_TXC0_PARSER_UDP_PTP_EN			| \
+	 AX_TXC0_PARSER_UDPV6_PTP_EN | AX_TXC0_PARSER_EVENT_PORT_EN)
+
+#define AX_DIVIDE_PTP_CLK_SHIFT		0
+#define AX_DIVIDE_AES_CLK_SHIFT		8
+
+#define AX_TS_SEG_1			1
+
+#define AX_TX_TIMESTAMPS		BIT(1)
+
+// PTP TX information returned by AX87279-NIC in proprietary URB
+struct ptp_info_279 {
+	u8	reserved	:3,
+		status		:1,
+		msg_type	:4;
+	__le16	sequence_id;
+	__le32	nsec;
+	__le32	sec_l;
+	__le16	sec_h;
+} __packed;
+
+// PTP TX information returned by AX88179A-NIC in proprietary URB
+struct ptp_info_179a {
+	u8	reserved	:3,
+		status		:1,
+		msg_type	:4;
+	u8	sequence_id;
+	__le32	nsec;
+	__le32	sec_l;
+	__le16	sec_h;
+} __packed;
+
+// Generic PTP TX information for matching with PTP frame
+struct ptp_info {
+	u8	msg_type;
+	u16	sequence_id;
+	u32	nsec;
+	u64	sec;
+};
+
+// Size of the TS request structure
+#define AX88179A_PTP_QUEUE_SIZE	5
+#define AX88279_PTP_EP4_SIZE ((2 * sizeof(struct ptp_info_279) * AX88179A_PTP_QUEUE_SIZE) + 1)
+
+struct ax88179a_ptp {
+	struct usbnet *dev;
+	struct ax88179_data *ax179_data;
+	struct ax_ptp_func *ptp_func;
+	struct ptp_clock_info ptp_ci;
+	struct ptp_clock *ptp_clock;
+	unsigned int phc_index;
+	bool tx_tstamp;
+	bool rx_tstamp;
+	struct urb *urb;
+	struct usb_ctrlrequest *ctrlreq;
+	unsigned char ep4_buf[AX88279_PTP_EP4_SIZE];
+	struct ptp_info ptp_info_buf[AX88179A_PTP_QUEUE_SIZE];
+	struct sk_buff_head tx_skbs;
+	int ptp_info_buf_head;
+	int ptp_info_buf_tail;
+	int (*pps_ctrl)(struct usbnet *dev, bool enable);
+	int (*ptp_config)(struct usbnet *dev, int speed);
+	int (*ptp_read_ts)(struct usbnet *dev);
+	struct work_struct process_ptp_info_buf;
+	struct work_struct req_tx_timestamp;
+};
+
+void ax88179a_ptp_kill_urbs(struct usbnet *dev);
+int ax88179a_ptp_register(struct usbnet *dev);
+void ax88179a_ptp_unregister(struct usbnet *dev);
+void ax88179a_process_rx_ts(struct sk_buff *skb, u64 timestamp_l, u64 timestamp_h);
+int ax88179a_hwtstamp_set(struct net_device *netdev,
+			  struct kernel_hwtstamp_config *config,
+			  struct netlink_ext_ack *extack);
+
+int ax88179a_hwtstamp_get(struct net_device *net,
+			  struct kernel_hwtstamp_config *config);
+
+#endif

-- 
2.47.3

