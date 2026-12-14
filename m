Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268296;
	b=Gw9b5Sk59JXCi60PgXxv7h6Di+w8vLb0MA3UBL6HD0f2U3yzwTAIoByhJYu+kstjK3/U
	 hG8KZ4+gSO9YagX11j+NUSpeOGh4qX3jEqlv4U9ciZBHcO84Mws/28pFEQp4NMYgmSNFi
	 6vVJ2L7DOkVkPYBgN3BR18+xHlqHLjZ+yZgF0IkHhG6KqULR4Lw7nTTVFyizTI4+j/nU3
	 kwYLOk7nec24UEP3xUhCqE0fbAaiujAiWkp8uSmSR16c+16VEJSZ2LbqvfMbCPJD7tlwP
	 F6berlrYjvT8AMpJre2nDlQVe6HhDV2EzUzzvFBoeqQ7XoU8Kf3pXSnDpvRlQEliO+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268296;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=w0jQduPOp4sRbMIkSPDIemotukxTZwTDZ/ZBhOX5+no=;
	b=r4CTxkLWkWqLynq83xv7gsJXgR2Kjje4Ykj3xLmaijkWi5k0+aLjo/Hqf+s+uLGFEOWI
	 OH17yHAd8hjffVQ5BdSi1una0S3dGuKnSfjD+rQ/H5z/Dykpjh+dKskrD3vToK4paedd1
	 3K3jiJ+XlIKRDeWbitk8oipRA/LM0786Ymu8vJ2vEUq+GzaQSS0aX+qgBqcrJ0i4XjtAN
	 llUjCutEeP0WIp2dAH6Br++bHKoSE6jEg27yT3xyhPK1IJVQWBZdzj0TPXiP2Lp1ukux/
	 ilwcijzbuc6CtjNgaqXhB8IhNOCk7NHpe21RM0lviM18XDQMA927jUg7xkvZp1Qgz+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=rObEJmhd;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=v8txfayA;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1487606A329;
	Mon, 14 Dec 2026 17:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1487606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=rObEJmhd;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=v8txfayA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797268294;
	bh=a9AjVDZhGOwcvC3CkrheS6E8miG+3MBO7I5uc73Tyt4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=rObEJmhdeedFbWL1+g+NMvpjjXWZhm/mupC9qVA8PGkVc+QhWf1zyicuWSXpw7DXQ
	 cecbS+3oye4iXtq2rzH9G5Ss3dvzy0CyEAIY1vfXMVChWRqB8ltWaAk8YEExDlcnCV
	 GfsD/++hkJe2C5/kWo56+0R4dMA6Lg1uvIwC8zHyz6zzfBxjTrMuNiz+3Jxqy0I2/U
	 bCSrCJiJjntu//f9HiY77GCL7ZqmgkZJCER+AxryYghNcLfrfi26q1m3zLS1nadkkY
	 M9wDPRbD0v9gTHyd9SX+PV5MGkZ/M6DCJvZeQcKhEqCJr6s4UAjuo2RTaGQ7R18H5Y
	 EcQuKrJR8VlJQ==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 20B9F4A182; Mon, 14 Dec 2026 17:11:34 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797268288;
	bh=a9AjVDZhGOwcvC3CkrheS6E8miG+3MBO7I5uc73Tyt4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=v8txfayAHZ0TPq7VPzCy0sFO6WXnLVTJXP53WHWMPHVD9tZYNtkC2P+CeUd+2HktL
	 4/0nDrB3ofLtPpI0goZmArWzmZ2EbCbCK6SYHZb3cfQPnCby0rFxDnfoE94h+JmSdb
	 ZHCXslZVD12HK21n8M/BhEaeTU+w0WgKW1Olvc2+cuN/UTqnMkYBjLvnp4ZV1ezsPY
	 vVaG9byIbFGHdP2xMdk7kyy1N0DXMNzry5NuNq9imPOm5ErwUD7p9tUGDnq/3TLB21
	 dR1fsfT7EVAJHjZNCkHevfMXzSFprgnhukWAdZ2WHiA5SD5ea2BH6UFYk/ZkeRToo8
	 3Dcs18Va/AGHg==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 980894A17B;
	Mon, 14 Dec 2026 17:11:28 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Mon, 14 Dec 2026 18:08:49 +0100
Subject: [PATCH net-next v3 2/3] net: usb: ax88179: Add PTP Implementation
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
Message-Id: <20261214-ptp-v3-2-6c4e3f343c31@birger-koblitz.de>
References: <20261214-ptp-v3-0-6c4e3f343c31@birger-koblitz.de>
In-Reply-To: <20261214-ptp-v3-0-6c4e3f343c31@birger-koblitz.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Richard Cochran <richardcochran@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birger Koblitz <mail@birger-koblitz.de>, 
 Manuel Ebner <manuelebnerli@mailbox.org>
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
Reviewed-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
 drivers/net/usb/Kconfig        |   1 +
 drivers/net/usb/Makefile       |   2 +-
 drivers/net/usb/ax88179a_ptp.c | 903 +++++++++++++++++++++++++++++++++++++++++
 drivers/net/usb/ax88179a_ptp.h | 242 +++++++++++
 4 files changed, 1147 insertions(+), 1 deletion(-)

diff --git a/drivers/net/usb/Kconfig b/drivers/net/usb/Kconfig
index cc8f2e150339915908fe1c28dea82e1103bbf17d..0e2f1e1b71370e7b5fc2cec61b6480769090f75c 100644
--- a/drivers/net/usb/Kconfig
+++ b/drivers/net/usb/Kconfig
@@ -198,6 +198,7 @@ config USB_NET_AX8817X
 config USB_NET_AX88179
 	tristate "ASIX AX88179/179A/178A USB 2.0/3.0 to 100M/1G/2.5GbE Adapters"
 	depends on USB_USBNET
+	depends on PTP_1588_CLOCK_OPTIONAL
 	select PHYLINK
 	select AX88796B_PHY
 	select CRC32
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
index 0000000000000000000000000000000000000000..27f0cf68117740572c4c254bc24d11f3e36e0273
--- /dev/null
+++ b/drivers/net/usb/ax88179a_ptp.c
@@ -0,0 +1,903 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/net_tstamp.h>
+#include <linux/ptp_classify.h>
+#include <linux/ptp_clock_kernel.h>
+#include "ax88179_lib.h"
+#include "ax88179a_ptp.h"
+
+#define ptp_to_dev(ptp) container_of(ptp, struct ax88179a_ptp, ptp_ci)
+
+static int ax88279_ptp_pbus_write_u32(struct usbnet *dev, u16 offset, u32 data)
+{
+	int ret;
+
+	ret = ax88179_write_u32(dev, AX88279_PBUS_A32, offset,
+				AX88279_PTP_REG_BASE_ADDR_HI, data);
+	if (ret < 0)
+		return ret;
+	return 0;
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
+	ax179_data = ax88179a_ptp->ax179_data;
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
+		if (nsec >= NSEC_PER_SEC) {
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
+	unsigned long flags;
+	bool found = false;
+	u16 sequence_id;
+
+	sequence_id = ntohs(ptp_hdr->sequence_id);
+	if (ptp->ax179_data->chip_version == AX_VERSION_AX88179A)
+		sequence_id &= 0xff;
+
+	spin_lock_irqsave(&ptp->ptp_info_buf_lock, flags);
+	while (ptp->ptp_info_buf_tail != ptp->ptp_info_buf_head && !found) {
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
+			found = true;
+		}
+		ptp->ptp_info_buf_tail++;
+		ptp->ptp_info_buf_tail %= AX88179A_PTP_INFO_BUF_SIZE;
+	}
+	spin_unlock_irqrestore(&ptp->ptp_info_buf_lock, flags);
+
+	return !!found;
+}
+
+static void ax88279_process_tx_ts(struct work_struct *work)
+{
+	struct ptp_header *ptp_hdr;
+	struct sk_buff *skb, *tmp;
+	struct ax88179a_ptp *ptp;
+	unsigned long flags;
+	int type;
+
+	ptp = container_of(work, struct ax88179a_ptp, process_ptp_info_buf);
+
+	spin_lock_irqsave(&ptp->tx_skbs.lock, flags);
+	skb_queue_walk_safe(&ptp->tx_skbs, skb, tmp) {
+		type = ptp_classify_raw(skb);
+		if (type != PTP_CLASS_NONE) {
+			ptp_hdr = ptp_parse_header(skb, type);
+			if (ptp_hdr)
+				match_ptp_ts(ptp, ptp_hdr, skb, type);
+		}
+	}
+	spin_unlock_irqrestore(&ptp->tx_skbs.lock, flags);
+}
+
+static void ax88279_read_ts_complete(struct urb *urb)
+{
+	struct ax88179_data *ax179_data;
+	struct ptp_info_279 *ptp_info;
+	int status = urb->status;
+	struct ax88179a_ptp *ptp;
+	unsigned long flags;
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
+	if (status < 0)
+		goto out;
+
+	if (urb->actual_length < AX88279_PTP_EP4_SIZE)
+		return;
+
+	usb_mark_last_busy(dev->udev);
+
+	// There can only be 2 packets in this buffer
+	offset = (ptp->ep4_buf[AX88279_PTP_EP4_SIZE - 1] & AX_TS_SEG_1) ?
+			0 : (sizeof(struct ptp_info_279) * AX88179A_PTP_QUEUE_SIZE);
+
+	ptp_info = (struct ptp_info_279 *)&ptp->ep4_buf[offset];
+	spin_lock_irqsave(&ptp->ptp_info_buf_lock, flags);
+	for (int i = 0; i < AX88179A_PTP_QUEUE_SIZE; i++) {
+		int j;
+
+		j = ptp->ptp_info_buf_head;
+		if (ptp_info[i].info & AX179A_PTP_INFO_STATUS) {
+			ptp->ptp_info_buf[j].msg_type =
+				FIELD_GET(AX179A_PTP_INFO_MSG_TYPE, ptp_info[i].info);
+			ptp->ptp_info_buf[j].sequence_id = le16_to_cpu(ptp_info[i].sequence_id);
+			ptp->ptp_info_buf[j].nsec = le32_to_cpu(ptp_info[i].nsec);
+			ptp->ptp_info_buf[j].sec = le16_to_cpu(ptp_info[i].sec_h);
+			ptp->ptp_info_buf[j].sec <<= 32;
+			ptp->ptp_info_buf[j].sec |= le32_to_cpu(ptp_info[i].sec_l);
+			ptp->ptp_info_buf_head++;
+			ptp->ptp_info_buf_head %= AX88179A_PTP_INFO_BUF_SIZE;
+		}
+	}
+	spin_unlock_irqrestore(&ptp->ptp_info_buf_lock, flags);
+	schedule_work(&ptp->process_ptp_info_buf);
+out:
+	switch (status) {
+	case 0: /* success */
+		break;
+	case -ECONNRESET:
+	case -ENOENT:		/* urb killed */
+	case -ESHUTDOWN:	/* hardware gone */
+		netif_info(dev, ifdown, dev->net,
+			   "PTP Timestamp URB error, code %d\n", status);
+		return;
+	default:
+		netdev_info(dev->net, "PTP Timestamp URB status %d\n", status);
+		break;
+	}
+	ptp->ptp_read_ts(dev);
+}
+
+void ax88179a_ptp_age_out_skbs(struct ax88179a_ptp *ptp)
+{
+	struct sk_buff *skb, *tmp;
+	unsigned long flags;
+
+	spin_lock_irqsave(&ptp->tx_skbs.lock, flags);
+	skb_queue_walk_safe(&ptp->tx_skbs, skb, tmp) {
+		if (time_after(*(unsigned long *)skb->cb + AX88179A_PTP_TIMEOUT,
+			       jiffies))
+			break;
+		__skb_unlink(skb, &ptp->tx_skbs);
+		dev_kfree_skb_any(skb);
+	}
+	spin_unlock_irqrestore(&ptp->tx_skbs.lock, flags);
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
+	ret = usb_submit_urb(urb, GFP_ATOMIC);
+	if (ret == -ENODEV) {
+		netdev_err(dev->net, "Error submitting PTP bulk message: status=%d", ret);
+		netif_device_detach(dev->net);
+	}
+
+	return ret;
+}
+
+static int ax88179a_ptp_read_ts(struct usbnet *dev)
+{
+	struct ax88179_data *ax179_data = dev->driver_priv;
+	struct ax88179a_ptp *ptp = ax179_data->ptp;
+	struct ptp_info_179a *ptp_info;
+	unsigned long flags;
+	int count = 0;
+	int ret;
+
+	memset(ptp->ep4_buf, 0, AX88279_PTP_EP4_SIZE);
+	ret = ax88179_read_cmd(dev, AX_PTP_TIMESTAMP_REQ, 0, 0, AX88279_PTP_EP4_SIZE, ptp->ep4_buf);
+	if (ret < 0) {
+		netdev_err(dev->net, "Error submitting PTP control message: status=%d", ret);
+		netif_device_detach(dev->net);
+		return ret;
+	}
+	if (ret < AX88179A_PTP_QUEUE_SIZE * sizeof(struct ptp_info_179a))
+		return -EIO;
+
+	ptp_info = (struct ptp_info_179a *)ptp->ep4_buf;
+	spin_lock_irqsave(&ptp->ptp_info_buf_lock, flags);
+	for (int i = 0; i < AX88179A_PTP_QUEUE_SIZE; i++) {
+		if (ptp_info[i].info & AX179A_PTP_INFO_STATUS) {
+			int j;
+
+			j = ptp->ptp_info_buf_head;
+			ptp->ptp_info_buf[j].msg_type =
+				FIELD_GET(AX179A_PTP_INFO_MSG_TYPE, ptp_info[i].info);
+			ptp->ptp_info_buf[j].sequence_id = ptp_info[i].sequence_id;
+			ptp->ptp_info_buf[j].nsec = le32_to_cpu(ptp_info[i].nsec);
+			ptp->ptp_info_buf[j].sec = le16_to_cpu(ptp_info[i].sec_h);
+			ptp->ptp_info_buf[j].sec <<= 32;
+			ptp->ptp_info_buf[j].sec |= le32_to_cpu(ptp_info[i].sec_l);
+			ptp->ptp_info_buf_head++;
+			ptp->ptp_info_buf_head %= AX88179A_PTP_INFO_BUF_SIZE;
+			count++;
+		}
+	}
+	spin_unlock_irqrestore(&ptp->ptp_info_buf_lock, flags);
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
+	ret = ax88179_write_u32(dev, AX88179A_PBUS_REG, 0x1894, 0x000F, reg32);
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
+	ret = ax88179_write_u32(dev, AX88279_PBUS_A32, 0xF8C8, 0x000C, reg32);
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
+	ax88179_write_u32(dev, AX_PTP_OP, AX_SET_ADDEND, 0, new_addend_val);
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
+	case SPEED_10:
+		ptp_tx_delay[0] = 0xB7;
+		ptp_tx_delay[1] = 0x0F;
+		ptp_tx_delay[4] = ptpset;
+		ptp_rx_delay[0] = 0xAC;
+		ptp_rx_delay[1] = 0x0A;
+		ptp_rx_delay[4] = ptpset;
+		break;
+	case SPEED_100:
+		ptp_tx_delay[0] = 0x64;
+		ptp_tx_delay[4] = ptpset;
+		ptp_rx_delay[0] = 0x22;
+		ptp_rx_delay[1] = 0x01;
+		ptp_rx_delay[4] = ptpset;
+		break;
+	case SPEED_1000:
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
+	ax88279_ptp_pbus_write_u32(dev, AX88279_PTP_LCK_CTRL0,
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
+	return 0;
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
+	u8 ptp_ver = 0;
+	int ret = 0;
+
+	ax179_data = dev->driver_priv;
+	ax88179a_ptp = kzalloc_obj(*ax88179a_ptp);
+	if (!ax88179a_ptp)
+		return -ENOMEM;
+	ax88179a_ptp->ep4_buf = kzalloc(AX88279_PTP_EP4_SIZE, GFP_KERNEL);
+	if (!ax88179a_ptp->ep4_buf) {
+		ret = -ENOMEM;
+		goto no_mem;
+	}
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
+	spin_lock_init(&ax88179a_ptp->ptp_info_buf_lock);
+
+	switch (ax179_data->chip_version) {
+	case AX_VERSION_AX88279:
+		ax88179a_ptp->urb = usb_alloc_urb(0, GFP_KERNEL);
+		if (!ax88179a_ptp->urb) {
+			ret = -ENOMEM;
+			goto err;
+		}
+		ax88179a_ptp->pps_ctrl = ax88279_ptp_pps_ctrl;
+		ax88179a_ptp->ptp_config = ax88279_ptp_config;
+		ax88179a_ptp->ptp_read_ts = ax88279_ptp_read_ts;
+		netdev_info(dev->net, "PTP enabled on AX88279\n");
+		break;
+
+	case AX_VERSION_AX88179A:
+		ax88179a_ptp->urb = usb_alloc_urb(0, GFP_KERNEL);
+		if (!ax88179a_ptp->urb) {
+			ret = -ENOMEM;
+			goto err;
+		}
+		ax88179a_ptp->ctrlreq = kzalloc_obj(*ax179_data->ptp->ctrlreq);
+		if (!ax88179a_ptp->ctrlreq) {
+			ret = -ENOMEM;
+			goto no_ctrlreq;
+		}
+		if (ax88179_read_cmd(dev, AX88179A_ACCESS_BL,
+				     AX88179A_HW_EC_VERSION, 1, 1, &ptp_ver) < 0) {
+			ret = -ENODEV;
+			goto no_dev;
+		}
+		if (ptp_ver < 3) {
+			netdev_warn(dev->net, "PTP on AX88179A version %d < 3 unsupported\n",
+				    ptp_ver);
+			ret = -EOPNOTSUPP;
+			goto no_dev;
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
+	if (!ax88179a_ptp->ptp_clock || IS_ERR(ax88179a_ptp->ptp_clock)) {
+		dev_err(&dev->udev->dev, "ptp_clock_register failed\n");
+		ret = PTR_ERR(ax88179a_ptp->ptp_clock);
+		goto no_dev;
+	}
+
+	ax88179a_ptp->phc_index = ptp_clock_index(ax88179a_ptp->ptp_clock);
+
+	ax88179a_ptp->ax179_data = ax179_data;
+
+	return 0;
+
+no_dev:
+	if (ax179_data->chip_version == AX_VERSION_AX88179A) {
+		kfree(ax88179a_ptp->ctrlreq);
+
+		dev->net->features |= NETIF_F_SG | NETIF_F_TSO;
+		dev->net->hw_features |= NETIF_F_SG | NETIF_F_TSO;
+		dev->net->vlan_features |= NETIF_F_SG | NETIF_F_TSO;
+	}
+no_ctrlreq:
+	usb_free_urb(ax88179a_ptp->urb);
+no_mem:
+	kfree(ax88179a_ptp->ep4_buf);
+err:
+	kfree(ax88179a_ptp);
+	ax179_data->ptp = NULL;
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
+	if (ax88179a_ptp->ptp_clock)
+		ptp_clock_unregister(ax88179a_ptp->ptp_clock);
+
+	ax88179a_ptp->pps_ctrl(dev, false);
+	ax88179a_ptp_kill_urbs(dev);
+	if (ax179_data->chip_version == AX_VERSION_AX88179A)
+		cancel_work_sync(&ax88179a_ptp->req_tx_timestamp);
+	cancel_work_sync(&ax88179a_ptp->process_ptp_info_buf);
+
+	if (ax179_data->chip_version == AX_VERSION_AX88279) {
+		ax88279_ptp_pbus_write_u32(dev, AX88279_PTP_LCK_CTRL0, 0);
+		ax88279_ptp_pbus_write_u32(dev, AX88279_PTP_RX_CTRL0, 0);
+		ax88279_ptp_pbus_write_u32(dev, AX88279_PTP_TX_CTRL0, 0);
+	} else {
+		u8 reg8 = 0;
+
+		ax88179_read_cmd(dev, AX_PTP_CMD,  AX88179A_PTP_CTRL_1, 0, 1, &reg8);
+		reg8 &= ~(AX_PTP_CTRL_L3_EN | AX_PTP_CTRL_EN);
+		ax88179_write_cmd(dev, AX_PTP_CMD, AX88179A_PTP_CTRL_1, 0, 1, &reg8);
+		kfree(ax88179a_ptp->ctrlreq);
+	}
+	usb_free_urb(ax88179a_ptp->urb);
+	skb_queue_purge(&ax88179a_ptp->tx_skbs);
+
+	kfree(ax179_data->ptp);
+	ax179_data->ptp = NULL;
+}
diff --git a/drivers/net/usb/ax88179a_ptp.h b/drivers/net/usb/ax88179a_ptp.h
new file mode 100644
index 0000000000000000000000000000000000000000..b19027105ed5038279f74eb928a2f01ec05d094d
--- /dev/null
+++ b/drivers/net/usb/ax88179a_ptp.h
@@ -0,0 +1,242 @@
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
+
+#define AX88179A_PTP_TIMER_PERIOD	0x0A
+#define AX_PTP_PERIOD			0x0A
+#define AX88179A_PTP_TIMER_PERIOD_VAL	0x1034
+
+#define AX88179A_PTP_GET_80B_LCK	0x1014
+#define AX88179A_PTP_SET_80B_LCK	0x1008
+#define AX_PTP_DATA_LEN			0x000C
+
+#define AX88179A_PBUS_REG		0x10
+#define AX_PTP_CLK			0x13
+#define AX_PTP_CLK_SELECT_DIVIDE	0x040000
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
+#define AX88279_PTP_LCK_CTRL0		0x1000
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
+	u8	info;
+	__le16	sequence_id;
+	__le32	nsec;
+	__le32	sec_l;
+	__le16	sec_h;
+} __packed;
+
+// PTP TX information returned by AX88179A-NIC in proprietary URB
+struct ptp_info_179a {
+	u8	info;
+	u8	sequence_id;
+	__le32	nsec;
+	__le32	sec_l;
+	__le16	sec_h;
+} __packed;
+
+#define AX179A_PTP_INFO_STATUS		BIT_U8(3)
+#define AX179A_PTP_INFO_MSG_TYPE	GENMASK_U8(7, 4)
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
+#define AX88179A_PTP_TIMEOUT	msecs_to_jiffies(20)
+#define AX88179A_PTP_MAX_SKBS		256
+#define AX88179A_PTP_INFO_BUF_SIZE	256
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
+	unsigned char *ep4_buf;
+	struct ptp_info ptp_info_buf[AX88179A_PTP_INFO_BUF_SIZE];
+	struct sk_buff_head tx_skbs;
+	int ptp_info_buf_head;
+	int ptp_info_buf_tail;
+	spinlock_t ptp_info_buf_lock;  /* protect ptp_info_buf */
+	int (*pps_ctrl)(struct usbnet *dev, bool enable);
+	int (*ptp_config)(struct usbnet *dev, int speed);
+	int (*ptp_read_ts)(struct usbnet *dev);
+	struct work_struct process_ptp_info_buf;
+	struct work_struct req_tx_timestamp;
+};
+
+void ax88179a_ptp_age_out_skbs(struct ax88179a_ptp *ptp);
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

