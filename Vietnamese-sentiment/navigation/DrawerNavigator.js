import { createDrawerNavigator } from '@react-navigation/drawer';
import HomeScreen from '../screens/HomeScreen';
import ProfileScreen from '../screens/ProfileScreen';

const Drawer = createDrawerNavigator();

export default function DrawerNavigator() {
  return (
    <Drawer.Navigator
      screenOptions={{
        headerStyle: { backgroundColor: '#FF6B6B' },
        headerTintColor: '#FFF',
        drawerActiveTintColor: '#FF6B6B',
        drawerInactiveTintColor: '#333',
        drawerStyle: { backgroundColor: '#FFF9F0', width: 240 },
      }}
    >
      <Drawer.Screen name="Trang chủ" component={HomeScreen} />
      <Drawer.Screen name="Hồ sơ" component={ProfileScreen} />
    </Drawer.Navigator>
  );
}