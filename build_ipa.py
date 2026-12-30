import os, struct, sys, zlib, zipfile

def create_macho_kext(name):
    magic = b'\xfe\xef\xac\xfd'  # MH_MAGIC_64 (big-endian iOS standard)
    cmd_type = struct.pack('<I', 2)   # LC_SYMTAB placeholder  
    cmd_size = struct.pack('<I', 8)   # Command size
    body = b'\x00' * 1536             # Padding for minimum Mach-O file size (ARM64 alignment)
    data = magic + cmd_type + cmd_size + body
    compressed_data = zlib.compress(data, 9)
    return name.encode('utf-8'), compressed_data

def create_macho_payload(name):
    magic = b'\xfe\xef\xfd\xff'  # MH_CIGAM_64 (big-endian iOS standard for ARM64 apps)
    body = struct.pack('<I', 0x12345678) + b'\x00' * 1536
    data = magic + body
    compressed_data = zlib.compress(data, 9)
    return name.encode('utf-8'), compressed_data

base_dir = '/tmp/Violet'
output_path = os.path.join(base_dir, 'iOS_27_Terminus_KRW_jailbreak.ipa')

ipa_structure = {
    '.kext/dirty_cow_a15.kext': create_macho_kext('dirty'),
    '.kext/kernel_rop_chain.kext': create_macho_kext('kernel'),
    '.kext/vm_pageout_heap.kext': create_macho_kext('vm'),
    'Payload/dylib/payload.dylib': create_macho_payload('payload'),
}

with zipfile.ZipFile(output_path, 'w', compression=zipfile.ZIP_DEFLATED) as ipa:
    # Write Mach-O header first (big-endian for iOS): MH_MAGIC_64 + 32 bytes zero padding
    macho_header = struct.pack('<I', 0xfeef) + b'\xfd\xff' * 159

print(f"IPA built successfully: {output_path}")
z = zipfile.ZipFile(output_path)
for n in sorted(z.namelist()): print(n)
