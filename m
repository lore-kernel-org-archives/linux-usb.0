Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008965;
	b=q00k5Xdg5Wdgi0UVvCb16uFTwWnFfTN/4wRByiYFrm3F7YI1QS+JT0dMx+C4j42mU8Nv
	 bFosbGg+0IqUsV0JKFVGU9MVQeftyXES6KS6R6UPg+dZRrEPrtEGcSfer03tCNyj1o1iD
	 O+OMOwLcvfBOAPO9bjWliZL4OzDVrYJt0cAyRwpNVskovuU3Tfkf1LF+D63vvqwNArnSD
	 +AxLeAoGMuqkwGJGsBmoJLkDlCCIXOWZsVepTEJryMkN1fhQu6E9J6i42WArNWGfJ0pdm
	 7om1ZtPV2hX8+AD6aeTJqVdsf4NcufSdatyRU8hL2S5pyTwANFJYMISW9Fl/Id0xgjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008965;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7OJEHbm08w8yBqEQgl01zQNOi9Nyl4jbQDQ05MuO1Q8=;
	b=urhlx9MG8Lv7akcZQHLdxkbO5E+koHOwm/1R8xWoxkeul64JTn+/Mqj9reesmfubsJmQ
	 k0pdWBVna1ZVfucPGQ+l2VGfk5u/pvaTlolD+gSaLYdvNu17KDOyvBcW4ksvMlxzRKPY0
	 y7/J0Ub/krmuH4304IJ4XD13FfmRbQgaH7vzXbZcQ4ZxzoPvs88a9tbS0xaiPPU9QWShZ
	 Rq7mu3+BPnuI9nXTHDkAeOVN6cpBE8zyDlqcvpjubr01RHzUCT4ZmByuiLkECxr0Ee9aX
	 20NDCEnwLPO96oD9c3BmKYUP84yLWv3kEOBhyE4/5JQGk4RQrgpk4KwokS5mMFj/huw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRBD5ay6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D89606A32F;
	Fri, 11 Dec 2026 17:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRBD5ay6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797008965;
	b=nCKNyqQsytJ5lRPYYB/4hr02VF9oe6p1KHgsyjrweeNfxbZXr9WwyDh0ZNKw6fYFAbd6
	 phRamyQLO3p5tJOTh8QQzHxHfg9xOxXLl3uaklVe2uQaIT4S/TOl7+rmIHd1nhXdNAiuy
	 f838hxDzBkNeauFjRJmA3CK6X8sCvJVkasyI6oKXyR/1mtkAoHZ+8ggzoaAXsms5Jw+eo
	 s6vXN21o2mDtgV16HiMeZ9K079erHguotpYhNIvPFAM8lyPzZEIhuwRvTZXTGWgSPOi1G
	 vx3mougT3p+CyL8N2yR59/Hm1i1BcjBrBGtQK4kccBN71sVPvbRDAYeSEDFLtXJDQ1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008965;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7OJEHbm08w8yBqEQgl01zQNOi9Nyl4jbQDQ05MuO1Q8=;
	b=jpmLHfhfUNw8O2nh8ROnCQXRK9EAxj2G10Q8ogc+PfLTel9cLB47alnGpxDq54NxWdQ8
	 xSUWIVwQFFllV2Pff07/nLrPFIbsMl0gio6dPTn8pNgvFpjoohOlDKP4VP+ZEKwqiKZf/
	 8P5TpEB7LGk0vrArMLjO6YJ+CyXdlMGedZ1d0gLH2NIEYNwh2HrjG3ULgoId60lfgCuSk
	 gGXIrJzDuE1sO4Duaw+bcgipqoSD+cIsCYBhy2plDaj1iMlW7wqwSM6XZ8k4uOOocgWg7
	 n5HSnIhnhspBkEoa4rIUOhZB9oZFty+1cpLfnpNsS92qQbLc7y58/gaXdFiI97S5I2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A96B1F01563;
	Fri, 11 Dec 2026 17:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008964;
	bh=7OJEHbm08w8yBqEQgl01zQNOi9Nyl4jbQDQ05MuO1Q8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iRBD5ay6ZwcZme71c81z5m3fkaXfdRLp/oSfNjnkZbbnbg+hf7qKQ4bclgfsEd6Tm
	 wtu3LTw19AyezdJjwLKKA1DtOIwAnCtz8UTLP4CYNLsD0DR1ajWAQrIa/IM8iSIpQ5
	 3xkHY1vsFz0j+89g016gXj1rM4yTFLukPkNWJP7X2kfK3yjF9eU0BXtCGi1flJk6b/
	 O5dt2tZ0LPU00nOOmOwpHk654JjSiId80W95lVVIeSTwIVBq8OUmKZQjRLY3ztDreC
	 4fS5CNejGZzJD1KdY9aZ9vVUyTCeH5MtjRc9XUVd59GWiXqZai4zwC+hEJFBEfrDSu
	 X1Gulp+NGLi1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E23A45290B;
	Fri, 11 Dec 2026 17:09:23 +0000 (UTC)
From: Nicholas Velten via B4 Relay <devnull+nicholasfvelten.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 14:09:10 -0300
Subject: [PATCH v2] usb: gadget: u_ether: refuse to re-register a failed
 net_device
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
Message-Id: <20261211-fix-gadget-netdev-reregister-v2-1-b409c8d162be@gmail.com>
X-B4-Tracking: v=1; b=H4sIADUuHGsC/42NQQ6CMBBFr0Jm7ZiWIKauvIdhUdppqREw09poC
 He34AVcvuT99xeIxIEiXKoFmHKIYZ4K1IcKzKAnTxhsYahF3UohG3ThjV5bTwknSpYyMjH5EBM
 xnk/GNUIJ7aiHkngyFX/P37ofx1d/J5O25mYMZTjzZ//PcvP+vMoSJQrXK6mUslq0Vz/q8Diae
 YRuXdcvB7tmetoAAAA=
X-Change-ID: 20261014-fix-gadget-netdev-reregister-75cf4090afeb
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 syzbot+85ede281798faf736677@syzkaller.appspotmail.com, 
 Nicholas Velten <nicholasfvelten@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797008959; l=4493;
 i=nicholasfvelten@gmail.com; s=20261014; h=from:subject:message-id;
 bh=eQmp/nqaUIQDgNXDXUfVuBoC1ns2uVYDnkOT3/3raKM=;
 b=6TIEYV47NWv883+1bT/Thn5KzMmM3ad5u0H7tUC4Bo3DbANhiO/1Ce71rvC3vb3qUJrEfRLlN
 XB7Cs8jQCaVCcFJnnMq1m1+rjSSAjy43pTx3pG0aXmJEGaeaRDTTA6Q
X-Developer-Key: i=nicholasfvelten@gmail.com; a=ed25519;
 pk=WVTZgm6yXQ+XrhULAObg4lwcHPhhxAXrAY+YY6svXzg=
X-Endpoint-Received: by B4 Relay for nicholasfvelten@gmail.com/20261014
 with auth_id=1173
X-Original-From: Nicholas Velten <nicholasfvelten@gmail.com>
Reply-To: nicholasfvelten@gmail.com
Content-Transfer-Encoding: 7bit

From: Nicholas Velten <nicholasfvelten@gmail.com>

When register_netdevice() fails in or after netdev_register_kobject(),
it returns an error but leaves the net_device in NETREG_UNREGISTERED.
Such a device can never be registered again; the only valid thing to do
with it is free_netdev().

The configfs Ethernet functions (ECM, EEM, NCM, RNDIS and subset)
allocate their net_device once per function instance and register it
from the bind callback, retrying on every bind for as long as the device
is not registered (formerly tracked by a "bound" flag, now by
device_is_registered()). After a failed registration the next bind
therefore calls register_netdev() on an NETREG_UNREGISTERED device and
hits the BUG_ON() at the top of register_netdevice():

  kernel BUG at net/core/dev.c:11440!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:register_netdevice+0xc21/0x1d00
  Call Trace:
   register_netdev
   gether_register_netdev
   ncm_bind
   usb_add_function
   configfs_composite_bind
   gadget_bind_driver
   ...
   gadget_dev_desc_UDC_store

syzbot hits this by binding a gadget from a memory cgroup with a tiny
limit, which makes the memcg-accounted allocations in
netdev_register_kobject() fail. That is why its bisection lands on
commit 425b9c7f51c9 ("memcg: accounting for objects allocated for new
netdevice"): that commit made the failure reachable that way, while the
retry itself is much older.

Refuse to register a net_device that is not NETREG_UNINITIALIZED in
gether_register_netdev(), which all of these functions use, so that the
bind fails with -EINVAL instead of crashing. The function instance has
to be recreated to get a usable net_device again.

Reproduced with fail-nth fault injection on the allocations of the
write() to the gadget's UDC attribute, binding again without injection
after each failed bind, using a fresh function instance per iteration:
without this change NCM, ECM and RNDIS hit the BUG_ON() at the 16th
injected allocation; with it, 400 iterations for NCM and 300 each for
ECM, EEM, RNDIS and subset complete with no BUG or KASAN report.

Fixes: 40d133d7f542 ("usb: gadget: f_ncm: convert to new function interface with backward compatibility")
Reported-by: syzbot+85ede281798faf736677@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=85ede281798faf736677
Signed-off-by: Nicholas Velten <nicholasfvelten@gmail.com>
---
The syzbot C reproducer did not reach the gadget bind in my virtme-ng
guest (its sandbox setup appears to fail there), so I reproduced with a
small fail-nth program instead. I can post it if useful.

Not tested: architectures other than x86_64, and the legacy (non-configfs)
gadgets that also call gether_register_netdev() (g_ether, g_multi,
g_ffs); they register once from their bind path and should be unaffected.

The f_phonet counterpart, where the failed device is freed instead and
the retry becomes a use-after-free, is posted separately:
https://lore.kernel.org/all/20261014-fix-phonet-free-on-failure-v1-1-3c93c48e7527@gmail.com/

Also touching gether_register_netdev(), without conflict:
"usb: gadget: u_ether: Fix NULL pointer deref in debug logging".

I used an AI assistant (Claude, claude-opus-5-5) to help analyze the
syzbot report, write the fail-nth reproducer and draft the patch and
changelog. I reviewed and tested the result myself. v1 disclosed this
with a trailer that has since been removed from the process docs, so
it is disclosed here instead.
---
Changes in v2:
- Drop the comment above the reg_state check (Greg)
- Drop the Assisted-by: trailer; AI use is disclosed above instead
- Link to v1: https://patch.msgid.link/20261014-fix-gadget-netdev-reregister-v1-1-0fb91999da06@gmail.com
---
 drivers/usb/gadget/function/u_ether.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/gadget/function/u_ether.c b/drivers/usb/gadget/function/u_ether.c
index 59d85d6a84a8..c8270b1baec3 100644
--- a/drivers/usb/gadget/function/u_ether.c
+++ b/drivers/usb/gadget/function/u_ether.c
@@ -865,6 +865,10 @@ int gether_register_netdev(struct net_device *net)
 
 	if (!net->dev.parent)
 		return -EINVAL;
+
+	if (net->reg_state != NETREG_UNINITIALIZED)
+		return -EINVAL;
+
 	dev = netdev_priv(net);
 	g = dev->gadget;
 

---
base-commit: a90ee4305c4a5df72c11b31dacfdc76e00fcf78a
change-id: 20261014-fix-gadget-netdev-reregister-75cf4090afeb

Best regards,
--  
Nicholas Velten <nicholasfvelten@gmail.com>


