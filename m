Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105455;
	b=uEettvVJkvspDEmhu/JCnjIvbw+OV5l/f+DM+NuHuWkMRUEssaqAt1omrVURfg/1/6CE
	 +58cZBWODoNm3pOnKZZ6uDfi5bEXTV9yp9YyxptqpZITUJQcsla6hFESxxIdPhvw6OcTe
	 1J6xX6peCKsy1WqDq1xIU3Y2Nyr+8L4XEiIN/Oo+RfX7+nIwWx0vMEexilb5d3ZcrPT4O
	 AGnv0NjezIBtCRuUdix1sZvcstNaJ5ssCE1XL8+KcGoJezrdzKYTErfETHGAE3EB8nU/t
	 8/NvEhLHcUObU51O6UZV4LfmGaqsZtxRerrk6tiVTJhEUHKZAzaS9OAibKsi2pQx0/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105455;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M42i6pSdk7LkVprIc2HFKXOaVl8RHgwZrkzQqWWyznc=;
	b=Hf9Iqn0bdEPKF4QwU0Opgz3gXWTxtk2BIAmN7h3XwNDhwJg7F9Zr8dLXd4CqAXJdoEN/
	 xhjEd/me1BKnqPmzsTuLo3BKJgVt06MNgSKfma267WbeOCWBOCOkb+wWEu6X/1XdW4svL
	 XbsD1ckA5c+0mu/3362liiAO59gUzGTKBiGApuoZcyaZSPVHMKqLTWWebHlGvRbbK8Q+q
	 I3fwUELURSA5ami0k3W7bVd46PpTo5AqihQvy3VpCdWEkcuzePPVVt3joYjGhAaimZeXi
	 /G8hauAaJC7gnZ1MGPh6WBegKHTLcbNaHnSQFoX3ULCZuiM56nWmgKLZtBKyGR9erGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lWMR/yzt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A77606A31A;
	Tue,  1 Dec 2026 06:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lWMR/yzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 542CB1F000C1;
	Tue,  1 Dec 2026 06:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796105455;
	bh=M42i6pSdk7LkVprIc2HFKXOaVl8RHgwZrkzQqWWyznc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lWMR/yztg6Inq6VtVeV5mMlkeDJM9P3i+ek7dvzeW6Uovom+lEL3P1V3nWb5X0aPz
	 e0Y/2Z1mC/8vdqu84fkGsIfBJIA+yVoCZG8SiYf14Mm4Ex7F333+JW4hEVCytbg+ys
	 3zS824MkkKzl0c2GKv7fRO0InRbFWh6X/j5fO0yM=
Date: Tue, 1 Dec 2026 07:10:52 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, khtsai@google.com,
	fangxy@xiaopeng.com, Randy Dunlap <rdunlap@infradead.org>,
	dbrownell@users.sourceforge.net, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH v7 2/2] usb: gadget: u_ether: fix out-of-bounds read in
 get_ether_addr
Message-ID: <2026120115-unaudited-tweak-1f3d@gregkh>
References: <20261201024415.3340593-1-liuc63@xiaopeng.com>
 <20261201024415.3340593-3-liuc63@xiaopeng.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201024415.3340593-3-liuc63@xiaopeng.com>

On Tue, Dec 01, 2026 at 10:44:15AM +0800, Liu Chao wrote:
> get_ether_addr() walks the MAC address string with a fixed six iteration
> loop, calling hex_to_bin() twice per iteration, and never checks for the
> terminating NUL.  A short string therefore makes it read past the end of
> the buffer.  The dev_addr and host_addr module parameters of the legacy
> gadget drivers are copied into their own kmalloc'ed buffer by
> param_set_charp(), so the overrun crosses a slab boundary and KASAN
> reports it at insmod time:
> 
>   # insmod g_ether.ko dev_addr=ab

Hey, don't do that and all will be fine :)

One can argue, this isn't a real issue at all, right?  You did something
foolish as root and boom, things blew up.

> 
>   BUG: KASAN: slab-out-of-bounds in get_ether_addr+0x1ec/0x230
>   Read of size 1 at addr ffff888009f91f53 by task insmod/70
>   ...
>    get_ether_addr+0x1ec/0x230
>    gether_set_dev_addr+0x6b/0x180
>    eth_bind+0xfd/0x3b0 [g_ether]
>    composite_bind+0x1bb/0x7b0
>    gadget_bind_driver+0x229/0xb00
>   ...
>   Allocated by task 70:
>    __kmalloc_noprof+0x1d1/0x4a0
>    param_set_charp+0x4a/0x220
>    parse_args+0x267/0x5c0
>    load_module+0x4f6a/0x6600
>   ...
>   The buggy address is located 0 bytes to the right of
>    allocated 19-byte region [ffff888009f91f40, ffff888009f91f53)
> 
> Besides reading past the end of the string, the loop ignores what
> hex_to_bin() returns: it yields -1 for a character that is not a hex
> digit, and that value is shifted and OR'ed into dev_addr unchecked, so a
> malformed address can be accepted as a valid one and the interface comes
> up with an address that nobody asked for:
> 
>   # insmod g_ether.ko dev_addr=aazz:cc:dd:ee:ff
>   # cat /sys/class/net/usb0/address
>   aa:ff:cc:dd:ee:ff
> 
> The configfs dev_addr and host_addr attributes of the ECM, EEM, NCM,
> RNDIS and subset functions reach the same parser through
> gether_set_dev_addr() and gether_set_host_addr().  Their store handler
> passes the whole configfs buffer on, so an overrun there stays inside the
> same object and is never reported, but a malformed address is silently
> accepted all the same.
> 
> Replace the open coded loop with parse_mac_pton() for the delimited
> notations and hex2bin() for the raw one, and keep the existing
> eth_random_addr() fallback for everything both of them reject.
> parse_mac_pton() checks the minimum length and every digit before writing
> anything to dev_addr, and hex2bin() stops at the first character that is
> not a hex digit, which the NUL terminator is, so neither reads past the
> end of the string.
> 
> The notations that keep working are the byte pair ones, ':' and '.', in
> any mixture, and the separator-less "aabbccddeeff".  What stops working
> is the Cisco notation "aabb.ccdd.eeff" and irregular groupings such as
> "123456:789abc", which the old loop only accepted because it skipped a
> delimiter wherever it happened to find one.  Supporting them would need
> a parser per grouping, so such input is now rejected.
> 
> Neither of the two should be missed: they are historical notations that
> are rarely met these days, and the commit that introduced the loop never
> said that it accepted them.  That commit only explains that it resolves
> a FIXME by adding module parameters for stable addresses, so skipping a
> delimiter wherever one happens to turn up reads as a simplification of
> the parser rather than as support for non-standard formats.
> 
> How a rejected address is reported depends on the caller.  The configfs
> attributes of the ECM, EEM, NCM, RNDIS and subset functions go through
> gether_set_dev_addr() and gether_set_host_addr(), which return -EINVAL,
> so the store fails and the attribute keeps its previous value: writing
> "aabb.ccdd.eeff" to dev_addr used to succeed and now fails.  The legacy
> module parameters call the same two setters but silently ignore their
> error, so the interface keeps the random address that
> gether_setup_name_default() picked when it was created, with nothing in
> the log to say why the requested address was not used.  Make
> get_ether_addr() warn once, inside its caller-supplied branch, when
> both parsers reject the string, so the user sees which address was
> rejected and that a random one is in use; the default case of no
> address given stays silent.  Also document the accepted formats in
> the configfs ABI files of all five functions.
> 
> Select GENERIC_NET_UTILS so that parse_mac_pton() is built in.
> 
> The loop is older than the git history.  It was introduced by the
> commit 331a2d82bcaf ("[PATCH] USB: ethernet/rndis gadget address params")
> from v2.6.7 in drivers/usb/gadget/ether.c, and commit 2b3d942c4878 ("usb
> ethernet gadget: split out network core") copied it into u_ether.c.
> That commit predates the git conversion and only resolves in the
> historic tree history.git, so the Fixes: tag points at the start of the
> official git era, commit 1da177e4c3f4 ("Linux-2.6.12-rc2"), and the
> commit that actually introduced the loop is named here in prose.

This wall of text is insane.  Please delete it all and just write it on
your own without a LLM.


> 
> Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> ---
> v7: as Andy suggested, place the warning once inside get_ether_addr(),
>     at the tail of the if (str) block, and revert both gether_set_dev_addr()
>     and gether_set_host_addr() to their pre-v6 plain early-return form; drop
>     the unreferenced Link: trailer from the commit message.
> v6: correct the commit message: the legacy module parameters do not go
>     through gether_setup_name() (it has no callers), they go through
>     gether_set_dev_addr() and gether_set_host_addr(), which return -EINVAL
>     and leave the random address picked at setup in place; make both setters
>     warn when get_ether_addr() rejects an address the caller supplied,
>     leaving the no-address default silent; amend the five configfs ABI notes
>     to say the raw notation matches at the beginning of the input, trailing
>     characters are ignored, and the address must be unicast and not
>     all-zero.
> v5: no driver code change.  Describe the configfs behaviour accurately
>     (a rejected address fails the store with -EINVAL and keeps the old
>     value), name all five functions that use the parser, document the
>     accepted formats in their configfs ABI files, restore a Fixes: tag
>     for 1da177e4c3f4 ("Linux-2.6.12-rc2") while keeping the real
>     introducing commit in prose, and say "minimum length" where v4 said
>     "length".
> v4: pick up Andy's Reviewed-by; name 331a2d82bcaf from v2.6.7 as the
>     commit that introduced the loop and note that it only resolves in
>     history.git; record that the notations being dropped are historical
>     and were never documented as supported.  No code change.
> v3: fall back to hex2bin() so that the separator-less notation keeps
>     working, as suggested by Andy; drop the Fixes tag, the loop predates
>     the git history.
> v2: rework on top of parse_mac_pton(), add the KASAN report and the
>     malformed address example, select GENERIC_NET_UTILS, drop Cc: stable
>     and the Reviewed-by.
> Link: https://lore.kernel.org/all/20261117090110.3263592-3-liuc63@xiaopeng.com/
> 
>  .../ABI/testing/configfs-usb-gadget-ecm       |  9 ++++++++-
>  .../ABI/testing/configfs-usb-gadget-eem       |  9 +++++++++
>  .../ABI/testing/configfs-usb-gadget-ncm       |  8 ++++++++
>  .../ABI/testing/configfs-usb-gadget-rndis     |  9 +++++++++
>  .../ABI/testing/configfs-usb-gadget-subset    |  9 +++++++++
>  drivers/usb/gadget/Kconfig                    |  1 +
>  drivers/usb/gadget/function/u_ether.c         | 20 +++++++++----------
>  7 files changed, 54 insertions(+), 11 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/configfs-usb-gadget-ecm b/Documentation/ABI/testing/configfs-usb-gadget-ecm
> index 732101ca9d0b..77fec9086ced 100644
> --- a/Documentation/ABI/testing/configfs-usb-gadget-ecm
> +++ b/Documentation/ABI/testing/configfs-usb-gadget-ecm
> @@ -17,4 +17,11 @@ Description:
>  			      - MAC address of device's end of this
>  				Ethernet over USB link
>  
> -
> +		host_addr and dev_addr accept a MAC address as six byte
> +		pairs separated by ':' or '.', in any mixture
> +		(aa:bb:cc:dd:ee:ff, aa.bb.cc.dd.ee.ff), or as twelve
> +		hexadecimal digits with no separator (aabbccddeeff) at the
> +		beginning of the input.  Trailing characters are ignored.
> +		The address must be unicast and not all-zero.  Anything
> +		else is rejected: the write fails with EINVAL and the
> +		attribute keeps its previous value.

This all is assumed, no need to add this, right?

> @@ -686,19 +686,19 @@ static int eth_stop(struct net_device *net)
>  static int get_ether_addr(const char *str, u8 *dev_addr)
>  {
>  	if (str) {
> -		unsigned	i;
> +		bool valid;
>  
> -		for (i = 0; i < 6; i++) {
> -			unsigned char num;
> +		/* Try the delimited formats first */
> +		valid = parse_mac_pton(str, dev_addr, ".:");
> +		if (valid && is_valid_ether_addr(dev_addr))
> +			return 0;
>  
> -			if ((*str == '.') || (*str == ':'))
> -				str++;
> -			num = hex_to_bin(*str++) << 4;
> -			num |= hex_to_bin(*str++);
> -			dev_addr [i] = num;
> -		}
> -		if (is_valid_ether_addr(dev_addr))
> +		/* Fall back to the raw format */
> +		valid = hex2bin(dev_addr, str, ETH_ALEN) == 0;
> +		if (valid && is_valid_ether_addr(dev_addr))
>  			return 0;
> +
> +		pr_warn("rejected ethernet address %s, using random\n", str);

dev_err()?

Why not be just more strict here and if the size is not ok, fail then?
This should be a very simple "parser".

thanks,

greg k-h
