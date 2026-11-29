Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962668;
	b=zaapxWI0ag+waanjYEAngNCTx2wKspe7IE+51rRTBiMVWRBRjEOYegFUU9ECChG31t1Q
	 776rzK8VMBpN132fahWVIPwF3iB/LiZgO729szKkToTI/99Qk282RdR+DRNFqFsPf4Tgm
	 ZVM+givoPAL71xChPjSWh0V10Apv24LKyULGLiqhiti5fw8d1Sxwd9iKHTBWHR3JXJLfV
	 cMLsirwnJcgwlcQU5XrEtD+P38gFpCQxAwRWpldTuQAabiBHxoyt6YYyjm4NNvfm2Tt80
	 4nHvxgIHuZ3+FmT4g7yJOvmLYNRaIoYMWM9FQXLc0YJ6Jt3aMJCl9lJqqCSnElovQnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=aeET0vEm3v28kwkVD87T4k6f9kuB/JFtGq606KK8QdY=;
	b=S+HoDRAs2KGYO3rh2ueppG4gTQga+NJ4nC4gDdsbgQiLFLCEPnnPB6YuJ9NIvpT2WxK0
	 loxzmyXhPC7AvXMkjxrirMxYM4E3S9TDudhyOFlDl8ums2FzsgkXgL9XA6SZKB3YxGQF2
	 /i9nezUQapCuXG4dbciVTnYxoi089OJoChoI6zI//nF0POSQB5/rv7WD/7fk2r/DsaYMa
	 dyPI3fcwc7U3oxKGn+ebpis5xjtSzz6pT3NTX8erhtxCg2lqwU0LM3H1peYjOt3UkY9P1
	 ZeKoZ2PcR+okp5ljecs+7nKqDS2P1uA5nvcHyrwgEPz1sZKhv8H6BcnGPaI4iEPmCPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5MQvhxi;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D6C606A325
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 14:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D6C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5MQvhxi
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921365696d9so68628846d6.1
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 06:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795962667; x=1796567467; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeET0vEm3v28kwkVD87T4k6f9kuB/JFtGq606KK8QdY=;
        b=S5MQvhxifajPlTvW9Gi4l85N+SVh3uXeyxZFBIBiVVXLI51YhX1JG9CIFXzhir9U+T
         bBfMtJfv2zNwrSIvaotDMdsF9e3W+byyaex2Yab/F0TpMib5IIXTuq5BdAiBIytE2QKb
         uGqqNkiPU3Q+YKP1558iQdp6ydVgL9vOYFd+40PoVl0FtYqYtMPVimul9OX3gQIEfxpy
         hhUFYAXxP/rKereJTLqRvy6DUmuq23KCPzDHz+SVh7VkxEA9A4lEugQHWkMB1nJ8oID6
         Tl7cfh/E0phf+TcPMIDfeSnmJn2ldrmYfEyvOY7ThqSx5el3K9xR21B+ljtUQzgl1K7x
         VLYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962667; x=1796567467;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aeET0vEm3v28kwkVD87T4k6f9kuB/JFtGq606KK8QdY=;
        b=o5ufAlV/oNawGIr5jAU+GertwB9FbfYNSX8xqsVF2tkbixio/4pWTGp6WWnzvyZB1y
         Ogfec1DKUSw7/Xcn6hW8VcgCpyxlEMkrTzNUrxFNRcc2JWDGZDX7d+VFsnCyWE+w0XlL
         Vl2LpWG/wnhvjggd24n6sF+TAIKmozBAAxgSESyKHm7YvFYDiToeHnu0vfOzwQNxPF7S
         HfCXpafRalBugCmCPnC0sS16e3OtKov588kNuDeFG2kUG7amW+mGg6bs5ZhPJzS08I4X
         FRhqLmS4z8R0kUQta4U7K7bvfe9fviPabgMv8fXiUwpgUUrThBRYZWYV3FLNkY7LpjoC
         1zBQ==
X-Gm-Message-State: APuU4Z8UF+yam+d1LZ+XHjfByh9vNLQtTjsGUTeScEKGob9FIAiWKPeW
	cmzt0vIZZtcIwoCQqVqlyD3HFt6tJWeSyiqrMGvGv+aHj4SfTng29THP3+Y+hPLzjhA=
X-Gm-Gg: AZFdTZcC0VfZ2LjC3L1C33yjb07w09LLPXJQuJKbrGat2F7XRUL6ezFrhUBAei6O9pb
	NnbqUdlOrb2hT1MWT/RAJVJvOzJLpYSKuWdUQuFoRxyxsUHlZVGA4h5njKn0WP7QYmUFlBk+8Ex
	U86QVazR4V+XlTxn51jki9lAJj3d2psKj4+HhqcQXBfPhNn/tXEfkJ665lQdBFI72WrAA5vpOBC
	aVoDQCwCyHU6EMnO5LNhcPEsPR0LwbwlsZjPC+BMBXcYbj250FiYUKLKj+ky+25hAymYSsqJRk+
	41FXozGEDKc+IlZ+4AlHzAsjNArVn68SRDXJL5Gd/fXJWf4jzjBHHS7iein2GIoyzsymNh233Ni
	kc1uLuWlUpzLdmNkjbT4wQlYdI+lcx+J7CRo4MGkyTQgs4kKyX5QPKeTnt8DtXTTQxc3V0I+9jK
	EzDPEtD9xaEMCEfhAcRJZa2kbCbhuiHaFlNrPwmSYVS65p54uNrN5+Y+ku9spt8zXBzkCV/Wgy9
	rn+fBpnTfJMuYqgcfykWzIbxF+vM+vl/K3d9EHWTVilY4b0uMJvTq5qO/+hkEBOho1yuNFyT4kR
	4sramDqM19aDmkPt
X-Received: by 2002:a05:6214:861f:b0:91e:7aca:9344 with SMTP id 6a1803df08f44-92134a78f39mr561458426d6.17.1795962666941;
        Sun, 29 Nov 2026 06:31:06 -0800 (PST)
Received: from [192.168.56.1] (104.244.89.145.16clouds.com. [104.244.89.145])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217efd0637sm114520386d6.42.2026.11.29.06.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:31:06 -0800 (PST)
Message-ID: <6b0c372a.1800fd7e.25977e.57fb@mx.google.com>
Date: Sun, 29 Nov 2026 06:31:06 -0800 (PST)
From: zhengzongmin <zhengzongmin8@gmail.com>
To: linux-usb@vger.kernel.org, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] USB: hso: fix skb leak on device close and teardown
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: zhengzongmin <zhengzongmin8@gmail.com>
Date: Sun, 29 Nov 2026 18:59:36 +0800
Subject: [PATCH] USB: hso: fix skb leak on device close and teardown

hso_net_start_xmit() stashes an outgoing skb in odev->skb_tx_buf when
hso_get_activity() returns -EAGAIN. Neither hso_net_close() nor
hso_free_net_device() frees that skb, so when the device is brought
down or disconnected before it resumes, the skb and its head buffer
are permanently leaked. syzbot hit this with an IPv6 Router
Solicitation packet allocated by ndisc_send_rs().

Free the stashed skb in both paths. dev_kfree_skb() is NULL-safe, so
no extra check is needed, and clear the pointer afterwards.

Reported-by: syzbot+bf62ca9997f43d2fa521@syzkaller.appspotmail.com
Signed-off-by: zhengzongmin <zhengzongmin8@gmail.com>
---
 drivers/net/usb/hso.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/usb/hso.c b/drivers/net/usb/hso.c
index 71caa37..2f46d51 100644
--- a/drivers/net/usb/hso.c
+++ b/drivers/net/usb/hso.c
@@ -726,6 +726,11 @@ static int hso_net_close()
 	/* no longer running */
 	clear_bit(HSO_NET_RUNNING, &odev->flags);
 
+	/* Release a packet stashed by hso_net_start_xmit() when the device
+	 * was busy. Otherwise it leaks when the device is brought down. */
+	dev_kfree_skb(odev->skb_tx_buf);
+	odev->skb_tx_buf = NULL;
+
 	hso_stop_net_device(odev->parent);
 
 	/* done */
@@ -2357,6 +2362,11 @@ static void hso_free_net_device()
 	if (hso_net->net)
 		unregister_netdev(hso_net->net);
 
+	/* A stashed skb may survive hso_net_close() if the device was never
+	 * brought up; make sure it is freed on the teardown path too. */
+	dev_kfree_skb(hso_net->skb_tx_buf);
+	hso_net->skb_tx_buf = NULL;
+
 	/* start freeing */
 	for (i = 0; i < MUX_BULK_RX_BUF_COUNT; i++) {
 		usb_free_urb(hso_net->mux_bulk_rx_urb_pool[i]);
-- 
2.55.0.windows.3
